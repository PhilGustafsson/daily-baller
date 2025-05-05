import { useMemo } from "react";
import { Player } from "../../models";
import GuessSummaryBox from "./GuessSummaryBox";
import { GuessSummaryBoxType } from "./GuessSummaryBox";
import {
  getAgeFromBirthDate,
  getGuessedResult,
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

  const birthdate = useMemo(() => {
    return getAgeFromBirthDate(guessedPlayer.birthDate);
  }, [guessedPlayer]);
  return (
    <div className="flex flex-row items-center w-full h-full justify-start mb-4 p-2 border-2 rounded-lg border-white bg-green-700">
      <div className="flex flex-col items-center justify-star w-[25%] h-full">
        <img
          src={guessedPlayer.imageUrl}
          alt={guessedPlayer.name}
          className="w-24 h-24 rounded-full"
        />
        <h2 className="sm:text-xs lg:text-lg text-white font-bold">
          {guessedPlayer.name}
        </h2>
      </div>
      <div className="flex flex-row items-center w-[75%] h-full justify-center bg-amber-50 ">
        <GuessSummaryBox title="Age" type={guessResult.age}>
          <h1>{birthdate}</h1>
        </GuessSummaryBox>
        <GuessSummaryBox title="Nationality" type={guessResult.nationality}>
          <h2>{guessedPlayer.nationality}</h2>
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
          <div>hej</div>
        </GuessSummaryBox>
        <GuessSummaryBox title="Position" type={guessResult.primaryPosition}>
          <div>{getPositionAbbreviation(guessedPlayer.primaryPosition)}</div>
        </GuessSummaryBox>
        <GuessSummaryBox title="Trophies" type={guessResult.trophies}>
          <div>hej</div>
        </GuessSummaryBox>
      </div>
    </div>
  );
};

export default GuessSummary;

[
  {
    age: GuessSummaryBoxType.CORRECT,
  },
];
