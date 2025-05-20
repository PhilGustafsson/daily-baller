import express from "express";
import "dotenv/config";
import { drizzle } from "drizzle-orm/node-postgres";
import * as schema from "./db/schema";
import { eq, ilike } from "drizzle-orm";
import { auth } from "express-oauth2-jwt-bearer";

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

const server = app.listen(3000, () => {
  console.log("Server is running on port 3000");
});
