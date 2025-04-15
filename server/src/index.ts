import express from "express";
import "dotenv/config";
import { drizzle } from "drizzle-orm/node-postgres";
import { eq } from "drizzle-orm";
import * as schema from "./db/schema";

const db = drizzle(process.env.DATABASE_URL!, {schema});

const app = express();

app.use(express.json());


// Hard coded as Rodri for now, should get daily player from database
app.get("/daily_player", async (req, res) => {
  const player = await db.query.playersTable.findFirst({
    where: (player, { eq }) => eq(player.name, "Rodri"),
    with: {
      playersToClubs: {
        columns: {
          clubId: false,
          playerId: false,
        },
        with: {
          club: true,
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
      imageUrl: true
    },
  });
  console.log(players); 
  res.json(players);
});

const server = app.listen(3000, () => {
  console.log("Server is running on port 3000");
});
