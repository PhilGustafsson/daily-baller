import { League, Player } from "../models";
import { GuessSummaryBoxType } from "./GuessRow/GuessSummaryBox";
import { ArrowDirection } from "./GuessRow/GuessSummaryBox";

export const getGuessedResult = (
  guessedPlayer: Player,
  correctPlayer: Player
): {
  [key: string]: GuessSummaryBoxType;
} => {
  const guessedPlayerAge = getAgeFromBirthDate(guessedPlayer.birthDate);
  const correctPlayerAge = getAgeFromBirthDate(correctPlayer.birthDate);
  const ageType = getSummaryBoxTypeFromInt(guessedPlayerAge, correctPlayerAge);
  const nationalityType = getSummaryBoxTypeFromString(
    guessedPlayer.nationality,
    correctPlayer.nationality
  );
  const clubsType = getSummaryBoxTypeFromArray(
    getClubIdsFromPlayer(guessedPlayer),
    getClubIdsFromPlayer(correctPlayer)
  );
  const leaguesType = getSummaryBoxTypeFromArray(
    getLeagueIdsFromPlayer(guessedPlayer),
    getLeagueIdsFromPlayer(correctPlayer)
  );
  const positionType = getSummaryBoxTypeFromString(
    guessedPlayer.primaryPosition,
    correctPlayer.primaryPosition
  );
  const lengthType = getSummaryBoxTypeFromInt(
    guessedPlayer.length,
    correctPlayer.length
  );
  const goalsType = getSummaryBoxTypeFromInt(
    guessedPlayer.totalGoals,
    correctPlayer.totalGoals
  );
  const marketValueType = getSummaryBoxTypeFromInt(
    guessedPlayer.marketValue,
    correctPlayer.marketValue
  );
  const trophiesType = getSummaryBoxTypeFromArray(
    getTrophyIdsFromPlayer(guessedPlayer),
    getTrophyIdsFromPlayer(correctPlayer)
  );

  return {
    age: ageType,
    nationality: nationalityType,
    clubs: clubsType,
    leagues: leaguesType,
    primaryPosition: positionType,
    length: lengthType,
    goals: goalsType,
    marketValue: marketValueType,
    trophies: trophiesType,
  };
};

const getSummaryBoxTypeFromString = (
  a: string,
  b: string
): GuessSummaryBoxType => {
  return a === b ? GuessSummaryBoxType.CORRECT : GuessSummaryBoxType.INCORRECT;
};

const getSummaryBoxTypeFromInt = (
  a: number,
  b: number
): GuessSummaryBoxType => {
  return a === b ? GuessSummaryBoxType.CORRECT : GuessSummaryBoxType.INCORRECT;
};

const getSummaryBoxTypeFromArray = (
  a: number[],
  b: number[]
): GuessSummaryBoxType => {
  const aSet = new Set(a.map((item) => item));
  const bSet = new Set(b.map((item) => item));
  console.log(aSet, bSet);
  if (aSet.size === bSet.size && [...aSet].every((id) => bSet.has(id))) {
    return GuessSummaryBoxType.CORRECT;
  }

  if ([...aSet].some((id) => bSet.has(id))) {
    return GuessSummaryBoxType.PARTIALLY_CORRECT;
  }

  return GuessSummaryBoxType.INCORRECT;
};

export const getAgeFromBirthDate = (birthDate: string): number => {
  const birthDateObj = new Date(birthDate);
  const today = new Date();
  let age = today.getFullYear() - birthDateObj.getFullYear();
  const monthDiff = today.getMonth() - birthDateObj.getMonth();

  if (
    monthDiff < 0 ||
    (monthDiff === 0 && today.getDate() < birthDateObj.getDate())
  ) {
    age--;
  }

  return age;
};

const getClubIdsFromPlayer = (player: Player): number[] => {
  return player.playersToClubs.map((club) => club.clubId);
};

const getLeagueIdsFromPlayer = (player: Player): number[] => {
  return player.playersToClubs.map((club) => club.club.league.id);
};

const getTrophyIdsFromPlayer = (player: Player): number[] => {
  return player.playersToTrophies.map((trophy) => trophy.trophy.id);
};

export const getPositionAbbreviation = (position: string): string => {
  const words = position.split(" ");
  if (words.length > 1) {
    return words
      .map((word) => word[0])
      .join("")
      .toUpperCase();
  }
  return position.slice(0, 2).toUpperCase();
};

export const getLeaguesFromPlayer = (player: Player): League[] => {
  let leagues: League[] = [];
  player.playersToClubs.forEach((club) => {
    if (!leagues.some((league) => league.id === club.club.league.id)) {
      leagues.push(club.club.league);
    }
  });
  return leagues;
};

export const getArrowDirectionFromAge = (
  guessedPlayerAge: number,
  correctPlayerAge: number
): ArrowDirection => {
  if (guessedPlayerAge < correctPlayerAge) {
    return ArrowDirection.UP;
  } else if (guessedPlayerAge > correctPlayerAge) {
    return ArrowDirection.DOWN;
  }
  return ArrowDirection.NONE;
};
