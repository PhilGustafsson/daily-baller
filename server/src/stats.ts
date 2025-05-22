export enum DailyGameStatus {
  WON,
  IN_PROGRESS,
  LOST,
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
  date: Date;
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
