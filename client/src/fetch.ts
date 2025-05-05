import { Player } from "./models";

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
