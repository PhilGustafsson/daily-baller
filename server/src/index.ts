import express from "express";
import "dotenv/config";
import { drizzle } from "drizzle-orm/node-postgres";
import * as schema from "./db/schema";
import { eq, ilike, count } from "drizzle-orm";
import { auth } from "express-oauth2-jwt-bearer";
import {
  DailyGameStatus,
  DailyGameSummary,
  getDailyGameStatus,
  getPlayerStats,
} from "./stats";

var cors = require("cors");

const db = drizzle(process.env.DATABASE_URL!, { schema });
const app = express();

const jwtCheck = auth({
  audience: "https://daily-baller.example.com",
  issuerBaseURL: "https://dev-daily-baller.eu.auth0.com/",
  tokenSigningAlg: "RS256",
});

app.use(express.json());
app.use(cors());

app.get("/daily_player/:date", async (req, res) => {
  const { date } = req.params;

  const dailyPlayer = await db.query.dailyPlayersTable.findFirst({
    where: (dailyPlayer, { eq }) => eq(dailyPlayer.date, date),
    with: {
      player: {
        with: {
          playersToClubs: {
            with: {
              club: {
                with: { league: true },
              },
            },
          },
          playersToTrophies: {
            with: {
              trophy: true,
            },
          },
        },
      },
    },
  });
  if (dailyPlayer) {
    res.json(dailyPlayer!.player);
  } else {
    res.status(404).json({ message: `No player found for date: ${date}` });
  }
});

app.get("/player/:id", async (req, res) => {
  const { id } = req.params;
  const player = await db.query.playersTable.findFirst({
    where: (player, { eq }) => eq(player.id, Number(id)),
    with: {
      playersToClubs: {
        with: {
          club: {
            with: { league: true },
          },
        },
      },
      playersToTrophies: {
        with: {
          trophy: true,
        },
      },
    },
  });
  res.json(player);
});

app.get("/search/:keyword", async (req, res) => {
  const { keyword } = req.params;
  const players = await db.query.playersTable.findMany({
    where: (player, { ilike }) => ilike(player.name, `%${keyword}%`),
    columns: {
      id: true,
      name: true,
      imageUrl: true,
    },
  });
  res.json(players);
});

app.get("/guesses/:date", jwtCheck, async (req, res) => {
  const { date } = req.params;
  const userId = req.auth?.payload.sub;

  // Find the daily player for the given date
  const dailyPlayer = await db.query.dailyPlayersTable.findFirst({
    where: (dailyPlayer, { eq }) => eq(dailyPlayer.date, date),
  });

  if (!dailyPlayer) {
    res.status(404).json({ message: `No player found for date: ${date}` });
    return;
  }

  // Only return guesses for the found dailyPlayerId and userId
  const guesses = await db.query.guessesTable.findMany({
    where: (guess, { eq, and }) =>
      and(eq(guess.dailyPlayerId, dailyPlayer.id), eq(guess.userId, userId!)),
  });

  res.json(guesses);
});

interface PutGuessBody {
  playerId: number;
  guessOrder: number;
}

app.put("/guess/:date", jwtCheck, async (req, res) => {
  const { date } = req.params;
  const userId = req.auth?.payload.sub;
  const { playerId, guessOrder }: PutGuessBody = req.body;
  const dailyPlayer = await db.query.dailyPlayersTable.findFirst({
    where: (dailyPlayer, { eq }) => eq(dailyPlayer.date, date),
  });
  if (!dailyPlayer) {
    res.status(404).json({ message: `No player found for date: ${date}` });
    return;
  }

  await db.insert(schema.guessesTable).values({
    guessOrder: guessOrder,
    userId: userId!,
    playerId: playerId,
    dailyPlayerId: dailyPlayer.id,
  });
  res.status(201).json({ message: "Guess created" });
});

app.get("/history", jwtCheck, async (req, res) => {
  // Fetch game history for the authenticated user
  const userId = req.auth?.payload.sub;
  const today = new Date().toISOString().split("T")[0];
  const guesses = await db.query.guessesTable.findMany({
    where: (guess, { eq }) => eq(guess.userId, userId!),
  });

  const allDailyPlayers = await db.query.dailyPlayersTable.findMany({
    where: (dailyPlayer, { lte }) => lte(dailyPlayer.date, today),
  });
  const result: Record<string, DailyGameSummary> = {};
  for (const dailyPlayer of allDailyPlayers) {
    result[dailyPlayer.date] = {
      date: dailyPlayer.date,
      amountOfGuesses: 0,
      status: DailyGameStatus.NOT_STARTED,
    };
  }

  const groupedGuesses: Record<number, typeof guesses> = {};
  for (const guess of guesses) {
    if (!groupedGuesses[guess.dailyPlayerId]) {
      groupedGuesses[guess.dailyPlayerId] = [];
    }
    groupedGuesses[guess.dailyPlayerId].push(guess);
  }
  const stats: DailyGameSummary[] = await Promise.all(
    Object.entries(groupedGuesses).map(async ([dailyPlayerId, guesses]) => {
      const dailyPlayer = await db.query.dailyPlayersTable.findFirst({
        where: (dailyPlayer, { eq }) =>
          eq(dailyPlayer.id, Number(dailyPlayerId)),
      });

      const status = getDailyGameStatus(guesses, dailyPlayer!.playerId);
      return {
        date: dailyPlayer!.date,
        amountOfGuesses: guesses.length,
        status,
      };
    })
  );

  for (const stat of stats) {
    result[stat.date] = stat;
  }

  res.json(Object.values(result).reverse());
});

app.get("/stats", jwtCheck, async (req, res) => {
  const userId = req.auth?.payload.sub;

  const guesses = await db.query.guessesTable.findMany({
    where: (guess, { eq }) => eq(guess.userId, userId!),
  });

  const groupedGuesses: Record<number, typeof guesses> = {};
  for (const guess of guesses) {
    if (!groupedGuesses[guess.dailyPlayerId]) {
      groupedGuesses[guess.dailyPlayerId] = [];
    }
    groupedGuesses[guess.dailyPlayerId].push(guess);
  }
  const stats: DailyGameSummary[] = await Promise.all(
    Object.entries(groupedGuesses).map(async ([dailyPlayerId, guesses]) => {
      const dailyPlayer = await db.query.dailyPlayersTable.findFirst({
        where: (dailyPlayer, { eq }) =>
          eq(dailyPlayer.id, Number(dailyPlayerId)),
      });

      const status = getDailyGameStatus(guesses, dailyPlayer!.playerId);
      return {
        date: dailyPlayer!.date,
        amountOfGuesses: guesses.length,
        status,
      };
    })
  );

  const userStats = getPlayerStats(stats);

  res.json(userStats);
});

app.get("/stats/:date", async (req, res) => {
  const { date } = req.params;
  const dailyPlayer = await db.query.dailyPlayersTable.findFirst({
    where: (dailyPlayer, { eq }) => eq(dailyPlayer.date, date),
  });
  if (!dailyPlayer) {
    res.status(404).json({ message: `No player found for date: ${date}` });
    return;
  }
  const guesses = await db.query.guessesTable.findMany({
    where: (guess, { eq }) => eq(guess.dailyPlayerId, dailyPlayer.id),
  });
  const groupedGuesses: Record<string, typeof guesses> = {};
  for (const guess of guesses) {
    if (!groupedGuesses[guess.userId]) {
      groupedGuesses[guess.userId] = [];
    }
    groupedGuesses[guess.userId].push(guess);
  }

  let totalFinishedGuesses = 0;
  let playersWon = 0;
  let playersLost = 0;

  Object.values(groupedGuesses).forEach((userGuesses) => {
    const status = getDailyGameStatus(userGuesses, dailyPlayer.playerId);
    if (status === DailyGameStatus.WON) {
      playersWon++;
    } else if (status === DailyGameStatus.LOST) {
      playersLost++;
    }
    if (
      status !== DailyGameStatus.IN_PROGRESS &&
      status !== DailyGameStatus.NOT_STARTED
    ) {
      totalFinishedGuesses += userGuesses.length;
    }
  });

  const averageGuesses = totalFinishedGuesses / (playersWon + playersLost) || 0;
  const playerStats = {
    averageGuesses,
    totalPlayers: Object.keys(groupedGuesses).length,
    playersWon,
  };
  res.json(playerStats);
});

const server = app.listen(3000, () => {
  console.log("Server is running on port 3000");
});
