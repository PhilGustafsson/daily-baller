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

export type Player = {
  id: number;
  name: string;
  length: number;
  birthDate: string;
  marketValue: number;
  playersToClubs: playersToClubs[];
  playersToTrophies: Trophy[];
  position: string;
  imageUrl: string;
  totalGoals: number;
};
