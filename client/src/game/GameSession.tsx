import { useState } from "react";
import { Player } from "../models";
import { fetchPlayerByName } from "../fetch";
import { useQuery } from "@tanstack/react-query";

interface GameSessionProps {
  correctPlayer: Player;
}

const GameSession = ({ correctPlayer }: GameSessionProps) => {
  const [search, setSearch] = useState("Search Player");
  const { data: searchedPlayer, isLoading: isLoadingSearchedPlayer } = useQuery(
    {
      queryKey: ["playerByName", search],
      queryFn: () => fetchPlayerByName(search),
    }
  );

  const [guessedPlayers, setGuessedPlayers] = useState<Player[]>([]);

  console.log("Guessed Players:", guessedPlayers);
  return (
    <div>
      <input
        type="text"
        value={search}
        onChange={(e) => setSearch(e.target.value)}
        placeholder="Search for a player"
      />
      <button
        onClick={() => {
          if (searchedPlayer) {
            setGuessedPlayers((prev: Player[]) => [...prev, searchedPlayer]);
          }
        }}
      >
        Guess
      </button>
      <h1>{correctPlayer.name}</h1>
      <img src={correctPlayer.imageUrl} alt={correctPlayer.name} />
      <h2>Clubs</h2>
      <ul>
        {correctPlayer.playersToClubs.map((p) => (
          <li key={p.club.id}>
            <img src={p.club.imageUrl} alt={p.club.name} />
          </li>
        ))}
      </ul>
    </div>
  );
};

export default GameSession;
