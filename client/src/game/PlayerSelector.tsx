import { AutoComplete } from "@/components/ui/autocomplete";
import { fetchPlayerById, fetchPlayersByName } from "@/fetch";
import { Player } from "@/models";
import { useQuery } from "@tanstack/react-query";
import { on } from "events";
import { useState } from "react";

interface PlayerSelectorProps {
  setGuessedPlayers: React.Dispatch<React.SetStateAction<Player[]>>;
  disabled?: boolean;
  onSelectPlayer: (player: Player) => void;
}

const PlayerSelector = ({
  setGuessedPlayers,
  disabled,
  onSelectPlayer,
}: PlayerSelectorProps) => {
  const [search, setSearch] = useState("");
  const [selectedPlayerId, setSelectedPlayerId] = useState<string>("");

  const { data: searchedPlayers, isLoading: isLoadingSearchedPlayers } =
    useQuery({
      queryKey: ["playersByName", search],
      queryFn: () => fetchPlayersByName(search),
    });

  return (
    <AutoComplete
      selectedValue={selectedPlayerId}
      onSelectedValueChange={async (value) => {
        if (value != "") {
          const player = await fetchPlayerById(Number(value));
          setGuessedPlayers((prev) => [player, ...prev]);
          onSelectPlayer(player);
        }
        // reset search
        setSelectedPlayerId("");
        setSearch("");
      }}
      searchValue={search}
      onSearchValueChange={(value) => {
        if (!disabled) {
          setSearch(value);
        }
      }}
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
  );
};
export default PlayerSelector;
