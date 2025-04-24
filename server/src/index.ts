import express from "express";
import "dotenv/config";
import { drizzle } from "drizzle-orm/node-postgres";
import * as schema from "./db/schema";
import { ilike } from "drizzle-orm";

var cors = require("cors");

const db = drizzle(process.env.DATABASE_URL!, { schema });
const app = express();

app.use(express.json());
app.use(cors());

// Hard coded as Rodri for now, should get daily player from database
app.get("/daily_player/:date", async (req, res) => {
  const { date } = req.params;
  // TODO: use date and select from DailyPlayer table
  console.log("Fetching daily player for date:", date);

  const player = await db.query.playersTable.findFirst({
    where: (player, { eq }) => eq(player.name, "Rodri"),
    with: {
      playersToClubs: {
        with: {
          club: {
            with: { league: true },
          },
        },
      },
      playersToTrophies: {
        columns: {
          trophyId: false,
          playerId: false,
        },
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
  console.log(players);
  res.json(players);
});

const server = app.listen(3000, () => {
  console.log("Server is running on port 3000");
});

app.get("/player/:name", async (req, res) => {
  const { name } = req.params;
  // TODO: use date and select from DailyPlayer table
  console.log("Fetching daily player for date:", name);

  const player = await db.query.playersTable.findFirst({
    where: (player, { ilike }) => ilike(player.name, `%${name}%`),
    with: {
      playersToClubs: {
        with: {
          club: {
            with: { league: true },
          },
        },
      },
      playersToTrophies: {
        columns: {
          trophyId: false,
          playerId: false,
        },
        with: {
          trophy: true,
        },
      },
    },
  });
  res.json(player);
});

app.get("/test", async (req, res) => {
  res.json({ message: "Hello from test" });
});
