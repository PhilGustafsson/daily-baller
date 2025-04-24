import { useState } from "react";
import { Player } from "../models";
import { fetchPlayerByName } from "../fetch";
import { useQuery } from "@tanstack/react-query";
import GuessSummary from "./GuessRow/GuessSummary";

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
      {isLoadingSearchedPlayer && <p>Loading...</p>}
      <button
        onClick={() => {
          if (searchedPlayer) {
            setGuessedPlayers((prev: Player[]) => [...prev, searchedPlayer]);
          }
        }}
      >
        Guess
      </button>
      <div className="flex flex-col items-center justify-center h-full w-[50vw] text-primary border-2 border-white rounded-lg p-4">
        {guessedPlayers.length > 0 &&
          guessedPlayers.map((guessedPlayer) => (
            <GuessSummary
              key={guessedPlayer.id}
              correctPlayer={correctPlayer}
              guessedPlayer={guessedPlayer}
            />
          ))}
      </div>
    </div>
  );
};

export default GameSession;
