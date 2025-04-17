import { Player } from "./models";

const API_URL = import.meta.env.VITE_API_URL;

export async function fetchDailyPlayer(date: string): Promise<Player> {
  const response = await fetch(`${API_URL}/daily_player/${date}`);
  return response.json();
}

export async function fetchPlayerByName(playerName: string): Promise<Player> {
  const response = await fetch(`${API_URL}/player/${playerName}`);
  return response.json();
}
