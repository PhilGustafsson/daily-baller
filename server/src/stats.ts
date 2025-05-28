export enum DailyGameStatus {
  WON,
  IN_PROGRESS,
  LOST,
  NOT_STARTED,
}

interface Guess {
  id: number;
  playerId: number;
  guessOrder: number;
  userId: string;
  dailyPlayerId: number;
  createdAt: string;
}

export interface DailyGameSummary {
  date: string;
  amountOfGuesses: number;
  status: DailyGameStatus;
}

export const getDailyGameStatus = (
  guesses: Guess[],
  correctPlayerId: number
): DailyGameStatus => {
  const amountOfGuesses = guesses.length;
  const hasWon = guesses.some((guess) => guess.playerId === correctPlayerId);

  return hasWon
    ? DailyGameStatus.WON
    : amountOfGuesses >= 10
      ? DailyGameStatus.LOST
      : DailyGameStatus.IN_PROGRESS;
};

export const getPlayerStats = (gameSummaries: DailyGameSummary[]) => {
  const totalFinishedGuesses = gameSummaries.reduce((acc, summary) => {
    if (
      summary.status === DailyGameStatus.WON ||
      summary.status === DailyGameStatus.LOST
    ) {
      return acc + summary.amountOfGuesses;
    }
    return acc;
  }, 0);

  const totalGames = gameSummaries.length;
  const gamesWon = gameSummaries.filter(
    (summary) => summary.status === DailyGameStatus.WON
  ).length;
  const gamesLost = gameSummaries.filter(
    (summary) => summary.status === DailyGameStatus.LOST
  ).length;
  const stats = {
    totalFinishedGuesses: totalFinishedGuesses,
    totalGames: totalGames,
    wonGames: gamesWon,
    lostGames: gamesLost,
    averageGuessesPerGame: totalFinishedGuesses / (gamesWon + gamesLost) || 0,
    winRate: totalGames > 0 ? (gamesWon / totalGames) * 100 : 0,
  };
  return stats;
};
