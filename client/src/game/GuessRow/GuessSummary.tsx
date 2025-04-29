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
    <div className="flex flex-row items-center w-full h-full justify-start border-white p-4 bg-amber-100 border-b-1">
      <div className="flex flex-col items-center justify-start bg-amber-950 w-[15%]">
        <img
          src={guessedPlayer.imageUrl}
          alt={guessedPlayer.name}
          className="w-24 h-24 rounded-full"
        />
        <h2 className="text-lg font-bold">{guessedPlayer.name}</h2>
      </div>
      <div className="flex flex-row items-center w-[85%] h-full justify-end bg-amber-700 ">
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
                className="w-8 h-8 m-1"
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
