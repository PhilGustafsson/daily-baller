import { useMemo } from "react";
import { Player } from "../../models";
import GuessSummaryBox from "./GuessSummaryBox";
import {
  getAgeFromBirthDate,
  getArrowDirectionFromAge,
  getGuessedResult,
  getLeaguesFromPlayer,
  getPositionAbbreviation,
} from "../players";

interface GuessSummaryProps {
  correctPlayer: Player;
  guessedPlayer: Player;
}

const GuessSummary = ({ correctPlayer, guessedPlayer }: GuessSummaryProps) => {
  const guessResult = useMemo(() => {
    return getGuessedResult(guessedPlayer, correctPlayer);
  }, [guessedPlayer, correctPlayer]);

  const age = useMemo(() => {
    return getAgeFromBirthDate(guessedPlayer.birthDate);
  }, [guessedPlayer]);

  const leagues = useMemo(() => {
    return getLeaguesFromPlayer(guessedPlayer);
  }, [guessedPlayer]);

  const arrowDirection = useMemo(() => {
    return getArrowDirectionFromAge(
      age,
      getAgeFromBirthDate(correctPlayer.birthDate)
    );
  }, [age, correctPlayer]);

  const flagURL =
    "https://flagcdn.com/" + guessedPlayer.nationality.toLowerCase() + ".svg";

  return (
    <div className="flex flex-row items-center w-full h-full justify-between mb-4 py-2 border-2 rounded-lg border-white bg-background">
      <div className="flex flex-col items-center sm:w-[15%] lg:w-[25%] tex">
        <img
          src={guessedPlayer.imageUrl}
          alt={guessedPlayer.name}
          className="h-16 w-16 lg:w-24 lg:h-24 rounded-full"
        />
        <h2 className="sm:text-xs lg:text-lg text-white font-bold text-center">
          {guessedPlayer.name}
        </h2>
      </div>
      <div className="flex flex-row items-center sm:w-[85%] lg:w-[75%] h-full">
        <GuessSummaryBox
          title="Age"
          type={guessResult.age}
          arrowDirection={arrowDirection}
        >
          <h1>{age}</h1>
        </GuessSummaryBox>
        <GuessSummaryBox title="Nationality" type={guessResult.nationality}>
          <img
            src={flagURL}
            alt={guessedPlayer.nationality}
            className="w-12 rounded-sm shadow-xs shadow-black"
            title={guessedPlayer.nationality}
          />
        </GuessSummaryBox>
        <GuessSummaryBox title="Clubs" type={guessResult.clubs}>
          <div className="flex flex-row items-center justify-center flex-wrap">
            {guessedPlayer.playersToClubs.map((club) => (
              <img
                key={club.club.id}
                src={club.club.imageUrl}
                alt={club.club.name}
                className="md:w-6 lg:w-8 xl:w-10 m-0.5 max-w-8"
                title={club.club.name}
              />
            ))}
          </div>
        </GuessSummaryBox>
        <GuessSummaryBox title="Leagues" type={guessResult.leagues}>
          <div className="flex flex-row items-center justify-center flex-wrap">
            {leagues.map((league) => (
              <img
                key={league.id}
                src={league.imageUrl}
                alt={league.name}
                className="md:w-6 lg:w-8 xl:w-10 m-0.5 max-w-8"
                title={league.name}
              />
            ))}
          </div>
        </GuessSummaryBox>
        <GuessSummaryBox title="Position" type={guessResult.primaryPosition}>
          <div>{getPositionAbbreviation(guessedPlayer.primaryPosition)}</div>
        </GuessSummaryBox>
        <GuessSummaryBox title="Trophies" type={guessResult.trophies}>
          <div className="flex flex-row items-center justify-center flex-wrap">
            {guessedPlayer.playersToTrophies.map((playerToTrophy) => (
              <img
                key={playerToTrophy.trophy.id}
                src={playerToTrophy.trophy.imageUrl}
                alt={playerToTrophy.trophy.name}
                className="md:w-6 lg:w-8 xl:w-10 m-0.5 max-w-8"
                title={playerToTrophy.trophy.name}
              />
            ))}
          </div>
        </GuessSummaryBox>
      </div>
    </div>
  );
};

export default GuessSummary;
