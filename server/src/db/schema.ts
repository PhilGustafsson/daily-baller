import { pgTable, integer, varchar, date, smallint } from "drizzle-orm/pg-core";

export const playersTable = pgTable("players", {
  id: integer().primaryKey().generatedAlwaysAsIdentity(),
  name: varchar({ length: 255 }).notNull(),
  birthDate: date("birth_date").notNull(),
  length: smallint().notNull(),
  nationality: varchar({ length: 255 }).notNull(),
  totalGoals: integer("total_goals").notNull(),
  marketValue: integer("market_value"),
  primaryPosition: varchar("primary_position", { length: 255 }).notNull(),
});
