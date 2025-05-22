import GameSession from "@/game/GameSession";
import { useQuery } from "@tanstack/react-query";
import {
  fetchDailyPlayer,
  fetchGuesses,
  fetchPlayersFromGuesses,
} from "../fetch";
import { useParams } from "react-router";
import { useAuth0 } from "@auth0/auth0-react";
import { useEffect, useMemo, useState } from "react";
import { Player } from "@/models";

const DailyGameLayout = () => {
  const { date } = useParams() as { date: string };
  const { isAuthenticated, getAccessTokenSilently } = useAuth0();
  const [localStorageGuesses, setLocalStorageGuesses] = useState<Player[]>([]);

  const { isLoading: isLoadingCorrectPlayer, data: correctPlayer } = useQuery({
    queryKey: ["daily_player", date],
    queryFn: () => fetchDailyPlayer(date),
  });

  const { isLoading: isLoadingDBGuesses, data: dbGuesses } = useQuery({
    queryKey: ["guess_date", date],
    enabled: isAuthenticated,
    queryFn: () => fetchGuesses(date, getAccessTokenSilently),
  });

  const {
    isLoading: isLoadingPreviouslyGuessedPlayers,
    data: previouslyGuessedPlayers,
  } = useQuery({
    queryKey: ["guesses", date],
    enabled: isAuthenticated && !isLoadingDBGuesses,
    queryFn: () => fetchPlayersFromGuesses(dbGuesses!),
  });

  console.log("db", dbGuesses);
  console.log("date", date);

  console.log("previouslyGuessedPlayers", previouslyGuessedPlayers);

  useEffect(() => {
    if (!isAuthenticated) {
      console.log("not authenticated");
      // get guesses from local storage
      const storedGuessedPlayers = localStorage.getItem(
        `guessedPlayers_${date}`
      );
      if (storedGuessedPlayers) {
        setLocalStorageGuesses(JSON.parse(storedGuessedPlayers));
      }
    }
  }, [date, isAuthenticated]);

  const previousGuessedPlayers = useMemo(() => {
    if (isAuthenticated) {
      return previouslyGuessedPlayers;
    } else {
      return localStorageGuesses;
    }
  }, [previouslyGuessedPlayers, localStorageGuesses, isAuthenticated]);

  const renderLoading = () => {
    return <div>Loading...</div>;
  };

  const renderContent = () => {
    return (
      <GameSession
        correctPlayer={correctPlayer!}
        date={date}
        previousGuessedPlayers={
          previousGuessedPlayers ? previousGuessedPlayers : []
        }
      />
    );
  };

  return (
    <>
      {isLoadingCorrectPlayer ||
      isLoadingDBGuesses ||
      isLoadingPreviouslyGuessedPlayers
        ? renderLoading()
        : renderContent()}
    </>
  );
};

export default DailyGameLayout;
