import { useMemo } from "react";
import { Player } from "../../models";
import GameSession from "../GameSession";
import GuessSummaryBox from "./GuessSummaryBox";
import { GuessSummaryBoxType } from "./GuessSummaryBox";
import { getAgeFromBirthDate, getGuessedResult } from "../players";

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
    <div className="flex flex-row items-center w-full justify-start border-white p-4 mb-4 bg-background border-b-1">
      <div className="flex flex-col items-center justify-start">
        <img
          src={guessedPlayer.imageUrl}
          alt={guessedPlayer.name}
          className="w-24 h-24 rounded-full"
        />
        <h2 className="text-lg font-bold">{guessedPlayer.name}</h2>
      </div>
      <GuessSummaryBox title="Age" type={guessResult.age}>
        <div>{birthdate}</div>
      </GuessSummaryBox>
      <GuessSummaryBox title="Nationality" type={guessResult.nationality}>
        <div>{guessedPlayer.nationality}</div>
      </GuessSummaryBox>
      <GuessSummaryBox title="Clubs" type={guessResult.clubs}>
        <div>hej</div>
      </GuessSummaryBox>
      <GuessSummaryBox title="Leagues" type={guessResult.leagues}>
        <div>hej</div>
      </GuessSummaryBox>
      <GuessSummaryBox title="Position" type={guessResult.primaryPosition}>
        <div>{guessedPlayer.primaryPosition}</div>
      </GuessSummaryBox>
      <GuessSummaryBox title="Trophies" type={guessResult.trophies}>
        <div>hej</div>
      </GuessSummaryBox>
    </div>
  );
};

export default GuessSummary;

[
  {
    age: GuessSummaryBoxType.CORRECT,
  },
];
