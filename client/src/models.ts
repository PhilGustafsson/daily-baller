export type League = {
  id: number;
  name: string;
  imageUrl: string;
};

export type Club = {
  id: number;
  name: string;
  league: League;
};

export type Trophy = {
  id: number;
  name: string;
  imageUrl: string;
};

export type Player = {
  id: number;
  name: string;
  length: number;
  age: number;
  marketValue: number;
  clubs: Club[];
  trophies: Trophy[];
  position: string;
  imageUrl: string;
};
