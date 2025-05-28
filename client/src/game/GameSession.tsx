import { useCallback, useEffect, useMemo, useState } from "react";
import { Player } from "../models";
import { putGuess, PutGuessBody } from "../fetch";
import { useMutation, useQueryClient } from "@tanstack/react-query";
import GuessSummary from "./GuessRow/GuessSummary";
import GuessTracker from "./GuessTracker";
import { Toaster } from "@/components/ui/sonner";
import GameSummaryModal from "./GameSummaryModal";

import { useAuth0 } from "@auth0/auth0-react";
import PlayerSelector from "./PlayerSelector";

interface GameSessionProps {
  correctPlayer: Player;
  date: string;
  previousGuessedPlayers: Player[];
}

const GameSession = ({
  correctPlayer,
  date,
  previousGuessedPlayers,
}: GameSessionProps) => {
  const { isAuthenticated, getAccessTokenSilently, user } = useAuth0();
  const queryClient = useQueryClient();
  const maxGuesses = 10;
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [guessedPlayers, setGuessedPlayers] = useState<Player[]>([]);
  const [hasWon, setHasWon] = useState(false);

  const postGuessMutation = useMutation({
    mutationFn: (body: PutGuessBody) => {
      return putGuess(body, date, getAccessTokenSilently);
    },
    onSuccess: () => {
      queryClient.invalidateQueries({
        queryKey: ["history", user?.sub],
      });
      queryClient.invalidateQueries({
        queryKey: ["guess_date", date, user?.sub],
      });
    },
  });

  const isGameOver = useMemo(() => {
    return hasWon || guessedPlayers.length >= maxGuesses;
  }, [guessedPlayers, hasWon]);

  useEffect(() => {
    setGuessedPlayers(previousGuessedPlayers);
  }, [previousGuessedPlayers]);

  useEffect(() => {
    if (isGameOver) {
      setIsModalOpen(true);
    }
  }, [isGameOver]);

  useEffect(() => {
    let newGuessedPlayer = guessedPlayers[0];
    if (!newGuessedPlayer) return;

    if (newGuessedPlayer.id === correctPlayer.id) {
      setHasWon(true);
    }
  }, [guessedPlayers]);

  const handleSaveGuess = useCallback(
    async (guessedPlayer: Player) => {
      if (isAuthenticated) {
        const body: PutGuessBody = {
          playerId: guessedPlayer.id,
          guessOrder: guessedPlayers.length,
        };
        postGuessMutation.mutate(body);
      } else {
        localStorage.setItem(
          `guessedPlayers_${date}`,
          JSON.stringify([guessedPlayer, ...guessedPlayers])
        );
      }
    },
    [guessedPlayers, date, isAuthenticated]
  );

  return (
    <div className="flex flex-col items-center w-full">
      <div className="flex mb-4 w-1/2 justify-center">
        <PlayerSelector
          setGuessedPlayers={setGuessedPlayers}
          disabled={isGameOver}
          onSelectPlayer={handleSaveGuess}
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
        date={date}
      />
    </div>
  );
};

export default GameSession;
