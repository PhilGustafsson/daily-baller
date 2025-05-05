import { useEffect, useState } from "react";
import { Player } from "../models";
import { fetchPlayerById, fetchPlayersByName } from "../fetch";
import { useQuery } from "@tanstack/react-query";
import GuessSummary from "./GuessRow/GuessSummary";
import { AutoComplete } from "@/components/ui/autocomplete";
import { c } from "node_modules/vite/dist/node/moduleRunnerTransport.d-CXw_Ws6P";

interface GameSessionProps {
  correctPlayer: Player;
}

const GameSession = ({ correctPlayer }: GameSessionProps) => {
  const [search, setSearch] = useState("");
  const [selectedPlayerId, setSelectedPlayerId] = useState<string>("");

  const { data: searchedPlayers, isLoading: isLoadingSearchedPlayers } =
    useQuery({
      queryKey: ["playersByName", search],
      queryFn: () => fetchPlayersByName(search),
    });

  const { data: selectedPlayer, isLoading: isLoadingSelectedPlayer } = useQuery(
    {
      queryKey: ["guessedPlayer", selectedPlayerId],
      queryFn: () => fetchPlayerById(Number(selectedPlayerId)),
      enabled: !!selectedPlayerId,
    }
  );

  useEffect(() => {
    if (selectedPlayer) {
      setGuessedPlayers((prev) => [selectedPlayer, ...prev]);
    }
    setSearch("");
    setSelectedPlayerId("");
  }, [selectedPlayer]);

  console.log("Selected Player:", selectedPlayer);
  console.log("selectedPlayerId:", selectedPlayerId);

  const [guessedPlayers, setGuessedPlayers] = useState<Player[]>([]);

  console.log("Guessed Players:", guessedPlayers);
  return (
    <div>
      <AutoComplete
        selectedValue={selectedPlayerId}
        onSelectedValueChange={(id) => {
          setSelectedPlayerId(id);
        }}
        searchValue={search}
        onSearchValueChange={setSearch}
        items={
          searchedPlayers?.map((player) => ({
            value: player.id.toString(),
            label: player.name,
          })) ?? []
        }
        isLoading={isLoadingSearchedPlayers}
        emptyMessage="No players found."
        placeholder="Search Player"
      />
      <div className="flex flex-col items-center justify-center h-full w-[75vw] text-primary border-2 border-white rounded-lg p-4">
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
