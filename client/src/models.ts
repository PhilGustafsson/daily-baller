export type League = {
  id: number;
  name: string;
  imageUrl: string;
};

export type Club = {
  id: number;
  name: string;
  league: League;
  imageUrl: string;
};

export type Trophy = {
  id: number;
  name: string;
  imageUrl: string;
};

export type playersToClubs = { clubId: number; playerId: number; club: Club };

export type playersToTrophies = {
  trophy: Trophy;
  playerId: number;
  trophyId: number;
};

export type Player = {
  id: number;
  name: string;
  length: number;
  nationality: string;
  birthDate: string;
  marketValue: number;
  playersToClubs: playersToClubs[];
  playersToTrophies: playersToTrophies[];
  primaryPosition: string;
  imageUrl: string;
  totalGoals: number;
};

export type Guess = {
  id: number;
  guessOrder: number;
  userId: string;
  playerId: number;
  dailyPlayerId: number;
  createdAt: string;
};
