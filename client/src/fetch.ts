import {
  DailyGameStats,
  DailyGameSummary,
  Guess,
  Player,
  UserGameStats,
} from "./models";

const API_URL = import.meta.env.VITE_API_URL;

export async function fetchDailyPlayer(date: string): Promise<Player> {
  const response = await fetch(`${API_URL}/daily_player/${date}`);
  return response.json();
}

export async function fetchPlayerById(playerId: number): Promise<Player> {
  const response = await fetch(`${API_URL}/player/${playerId}`);
  return response.json();
}

export async function fetchPlayersByName(
  playerName: string
): Promise<Player[]> {
  if (playerName.length < 2) {
    return [];
  }
  const response = await fetch(`${API_URL}/search/${playerName}`);
  return response.json();
}

export interface PutGuessBody {
  playerId: number;
  guessOrder: number;
}

export async function putGuess(
  body: PutGuessBody,
  date: string,
  tokenGetter: () => Promise<string>
): Promise<void> {
  const token = await tokenGetter();
  await fetch(`${API_URL}/guess/${date}`, {
    method: "PUT",
    body: JSON.stringify(body),
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${token}`,
    },
  });
}

export async function fetchGuesses(
  date: string,
  tokenGetter: () => Promise<string>
): Promise<Guess[]> {
  const token = await tokenGetter();
  const response = await fetch(`${API_URL}/guesses/${date}`, {
    headers: {
      Authorization: `Bearer ${token}`,
    },
  });
  return response.json();
}

export async function fetchPlayersFromGuesses(
  guesses: Guess[]
): Promise<Player[]> {
  guesses.sort((a, b) => b.guessOrder - a.guessOrder);
  const playerIds = guesses.map((guess) => guess.playerId);
  const players = await Promise.all(
    playerIds.map((playerId) => fetchPlayerById(playerId))
  );
  return players;
}

export async function fetchHistory(
  tokenGetter: () => Promise<string>
): Promise<DailyGameSummary[]> {
  const token = await tokenGetter();
  const response = await fetch(`${API_URL}/history`, {
    headers: {
      Authorization: `Bearer ${token}`,
    },
  });
  return response.json();
}

export async function fetchStats(
  tokenGetter: () => Promise<string>
): Promise<UserGameStats> {
  const token = await tokenGetter();
  const response = await fetch(`${API_URL}/stats`, {
    headers: {
      Authorization: `Bearer ${token}`,
    },
  });
  return response.json();
}

export async function fetchDailyGameStats(
  date: string
): Promise<DailyGameStats> {
  const response = await fetch(`${API_URL}/stats/${date}`);
  return response.json();
}
