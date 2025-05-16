interface GuessTrackerProps {
  guessCount: number;
  maxGuesses: number;
  hasWon: boolean;
}

const GuessTracker = ({
  guessCount,
  maxGuesses,
  hasWon,
}: GuessTrackerProps) => {
  return (
    <div className="flex flex-row">
      {Array.from({ length: maxGuesses }).map((_, i) => (
        <span
          key={i}
          className={`mx-1 w-4 h-4 rounded-full ${
            i < guessCount
              ? hasWon && i === guessCount - 1
                ? "bg-primary"
                : "bg-red-500"
              : "bg-gray-400"
          }`}
        />
      ))}
    </div>
  );
};

export default GuessTracker;
