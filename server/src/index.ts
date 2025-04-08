import express from "express";
import "dotenv/config";
import { drizzle } from "drizzle-orm/node-postgres";
import { eq } from "drizzle-orm";
import { playersTable } from "./db/schema";

const db = drizzle(process.env.DATABASE_URL!);

async function createOlaConny() {
  const player: typeof playersTable.$inferInsert = {
    name: "Ola Conny Ullared",
    birthDate: "1970-01-01",
    length: 180,
    nationality: "Sweden",
    totalGoals: 2010,
    marketValue: 1000000,
    primaryPosition: "Midfielder",
  };

  await db.insert(playersTable).values(player);

  const players = await db.select().from(playersTable);
  return players;
}

const app = express();

app.use(express.json());

app.get("/", async (req, res) => {
  const players = await db.select().from(playersTable);
  res.json(players);
});

const server = app.listen(3000, () => {
  console.log("Server is running on port 3000");
});
