import { useCallback, useEffect, useMemo, useState } from "react";
import { Player } from "../models";
import { fetchPlayerById, fetchPlayersByName } from "../fetch";
import { useQuery } from "@tanstack/react-query";
import GuessSummary from "./GuessRow/GuessSummary";
import { AutoComplete } from "@/components/ui/autocomplete";
import GuessTracker from "./GuessTracker";
import { Toaster } from "@/components/ui/sonner";
import { toast } from "sonner";
import GameSummaryModal from "./GameSummaryModal";
import Confetti from "react-confetti";

interface GameSessionProps {
  correctPlayer: Player;
  date: string;
}

const GameSession = ({ correctPlayer, date }: GameSessionProps) => {
  const maxGuesses = 10;
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [isConfettiActive, setIsConfettiActive] = useState(false);
  const [search, setSearch] = useState("");
  const [selectedPlayerId, setSelectedPlayerId] = useState<string>("");
  const [guessedPlayers, setGuessedPlayers] = useState<Player[]>([]);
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
    const storedGuessedPlayers = localStorage.getItem(`guessedPlayers_${date}`);
    if (storedGuessedPlayers) {
      setGuessedPlayers(JSON.parse(storedGuessedPlayers));
    }
  }, [date]);

  const hasWon = useMemo(() => {
    if (guessedPlayers.length === 0) return false;
    return guessedPlayers[0].id === correctPlayer.id;
  }, [guessedPlayers, correctPlayer]);

  useEffect(() => {
    if (selectedPlayer) {
      setGuessedPlayers((prev) => [selectedPlayer, ...prev]);
      localStorage.setItem(
        `guessedPlayers_${date}`,
        JSON.stringify([selectedPlayer, ...guessedPlayers])
      );

      setSelectedPlayerId("");
      setSearch("");
    }
  }, [selectedPlayer]);

  useEffect(() => {
    if (hasWon || guessedPlayers.length >= maxGuesses) {
      setIsModalOpen(true);
      if (hasWon) {
        setIsConfettiActive(true);
      }
    }
  }, [hasWon, guessedPlayers]);

  const handlePlayerSelect = useCallback(
    (id: string) => {
      if (id === "") {
        return;
      }
      if (hasWon) {
        toast.success("You already guessed the correct player!");
        return;
      }
      if (guessedPlayers.length >= maxGuesses) {
        toast.error("You have already used all your guesses!");
        return;
      }
      setSelectedPlayerId(id);
    },
    [hasWon, guessedPlayers.length, maxGuesses]
  );

  return (
    <div className="flex flex-col items-center w-full">
      <div className="flex mb-4 w-1/2 justify-center">
        <AutoComplete
          selectedValue={selectedPlayerId}
          onSelectedValueChange={handlePlayerSelect}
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
      </div>
      <div className="mb-2">
        <GuessTracker
          guessCount={guessedPlayers.length}
          maxGuesses={maxGuesses}
          hasWon={hasWon}
        />
      </div>
      <div className="flex flex-col w-full h-full items-center justify-center">
        {guessedPlayers.length > 0 &&
          guessedPlayers.map((guessedPlayer) => (
            <GuessSummary
              key={guessedPlayer.id}
              correctPlayer={correctPlayer}
              guessedPlayer={guessedPlayer}
            />
          ))}
      </div>
      <Toaster />
      <GameSummaryModal
        isOpen={isModalOpen}
        onOpenChange={setIsModalOpen}
        hasWon={hasWon}
        correctPlayer={correctPlayer}
        guessCount={guessedPlayers.length}
        maxGuesses={maxGuesses}
      />
      <Confetti
        run={isConfettiActive}
        recycle={false}
        numberOfPieces={350}
        onConfettiComplete={() => {
          setIsConfettiActive(false);
        }}
        gravity={0.2}
        tweenDuration={2500}
      />
    </div>
  );
};

export default GameSession;
