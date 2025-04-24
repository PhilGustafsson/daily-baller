import { Player } from "../../models";

interface GuessSummaryProps {
  correctPlayer: Player;
  guessedPlayer: Player;
}

const GuessSummary = ({ correctPlayer, guessedPlayer }: GuessSummaryProps) => {
  return (
    <div className="flex flex-row items-center w-full justify-start border-white p-4 mb-4 bg-background border-b-1">
      <div className="flex flex-col items-center justify-start">
        <img
          src={guessedPlayer.imageUrl}
          alt={guessedPlayer.name}
          className="w-24 h-24 rounded-full"
        />
        {correctPlayer.name}
        <h2 className="text-lg font-bold">{guessedPlayer.name}</h2>
      </div>
    </div>
  );
};

export default GuessSummary;
