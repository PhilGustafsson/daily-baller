import { relations } from "drizzle-orm";
import {
  pgTable,
  integer,
  varchar,
  date,
  smallint,
  primaryKey,
} from "drizzle-orm/pg-core";

export const playersTable = pgTable("players", {
  id: integer().primaryKey().generatedAlwaysAsIdentity(),
  name: varchar({ length: 255 }).notNull(),
  birthDate: date("birth_date").notNull(),
  length: smallint().notNull(),
  nationality: varchar({ length: 255 }).notNull(),
  totalGoals: integer("total_goals").notNull(),
  marketValue: integer("market_value"),
  primaryPosition: varchar("primary_position", { length: 255 }).notNull(),
  imageUrl: varchar("image_url", { length: 255 }).notNull(),
});

export const playersRelations = relations(playersTable, ({ many }) => ({
  playersToClubs: many(playersToClubsTable),
  playersToTrophies: many(playersToTrophiesTable),
}));

export const trophiesTable = pgTable("trophies", {
  id: integer().primaryKey().generatedAlwaysAsIdentity(),
  name: varchar({ length: 255 }).notNull(),
  imageUrl: varchar("image_url", { length: 255 }).notNull(),
});

export const trophiesRelations = relations(trophiesTable, ({ many }) => ({
  playersToTrophies: many(playersToTrophiesTable),
}));

export const playersToTrophiesTable = pgTable(
  "players_to_trophies",
  {
    playerId: integer("player_id")
      .notNull()
      .references(() => playersTable.id),
    trophyId: integer("trophy_id")
      .notNull()
      .references(() => trophiesTable.id),
  },
  (t) => [primaryKey({ columns: [t.playerId, t.trophyId] })]
);

export const playersToTrophiesRelations = relations(
  playersToTrophiesTable,
  ({ one }) => ({
    player: one(playersTable, {
      fields: [playersToTrophiesTable.playerId],
      references: [playersTable.id],
    }),
    trophy: one(trophiesTable, {
      fields: [playersToTrophiesTable.trophyId],
      references: [trophiesTable.id],
    }),
  })
);

export const leaguesTable = pgTable("leagues", {
  id: integer().primaryKey().generatedAlwaysAsIdentity(),
  name: varchar({ length: 255 }).notNull(),
  imageUrl: varchar("image_url", { length: 255 }).notNull(),
});

export const leaguesRelations = relations(leaguesTable, ({ many }) => ({
  clubs: many(clubsTable),
}));

export const clubsTable = pgTable("clubs", {
  id: integer().primaryKey().generatedAlwaysAsIdentity(),
  name: varchar({ length: 255 }).notNull(),
  imageUrl: varchar("image_url", { length: 255 }).notNull(),
  leagueId: integer("league_id")
    .notNull()
    .references(() => leaguesTable.id),
});

export const clubsRelations = relations(clubsTable, ({ one }) => ({
  league: one(leaguesTable, {
    fields: [clubsTable.leagueId],
    references: [leaguesTable.id],
  }),
}));

export const playersToClubsTable = pgTable(
  "players_to_clubs",
  {
    playerId: integer("player_id")
      .notNull()
      .references(() => playersTable.id),
    clubId: integer("club_id")
      .notNull()
      .references(() => clubsTable.id),
  },
  (t) => [primaryKey({ columns: [t.playerId, t.clubId] })]
);

export const playersToClubsRelations = relations(
  playersToClubsTable,
  ({ one }) => ({
    player: one(playersTable, {
      fields: [playersToClubsTable.playerId],
      references: [playersTable.id],
    }),
    club: one(clubsTable, {
      fields: [playersToClubsTable.clubId],
      references: [clubsTable.id],
    }),
  })
);

export const dailyPlayersTable = pgTable("daily_players", {
  id: integer().primaryKey().generatedAlwaysAsIdentity(),
  date: date().notNull(),
  playerId: integer("player_id")
    .notNull()
    .references(() => playersTable.id),
});

export const dailyPlayersRelations = relations(
  dailyPlayersTable,
  ({ one }) => ({
    player: one(playersTable, {
      fields: [dailyPlayersTable.playerId],
      references: [playersTable.id],
    }),
  })
);

export const guessesTable = pgTable("guesses", {
  id: integer().primaryKey().generatedAlwaysAsIdentity(),
  guessOrder: smallint("guess_order").notNull(),
  userId: varchar("user_id", { length: 255 }).notNull(),
  playerId: integer("player_id")
    .notNull()
    .references(() => playersTable.id),
  dailyPlayerId: integer("daily_player_id")
    .notNull()
    .references(() => dailyPlayersTable.id),
  createdAt: date("created_at").notNull().defaultNow(),
});

export const guessesRelations = relations(guessesTable, ({ one }) => ({
  player: one(playersTable, {
    fields: [guessesTable.playerId],
    references: [playersTable.id],
  }),
  dailyPlayer: one(dailyPlayersTable, {
    fields: [guessesTable.dailyPlayerId],
    references: [dailyPlayersTable.id],
  }),
}));
