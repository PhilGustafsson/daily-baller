import { DailyGameStatus } from "@/models";
import { Button } from "../ui/button";
import { useMemo } from "react";

interface GameHistoryPlayButtonProps {
  status: DailyGameStatus;
}

const GameHistoryPlayButton = ({ status }: GameHistoryPlayButtonProps) => {
  const buttonStyle = useMemo(() => {
    switch (status) {
      case DailyGameStatus.WON:
        return {
          text: "Summary",
          color: "bg-primary-700 hover:bg-green-800",
          textColor: "text-white",
        };
      case DailyGameStatus.IN_PROGRESS:
        return {
          text: "Continue",
          color: "bg-yellow-500 hover:bg-yellow-600",
          textColor: "text-white",
        };
      case DailyGameStatus.LOST:
        return {
          text: "Summary",
          color: "bg-red-600 hover:bg-red-700",
          textColor: "text-white",
        };
      case DailyGameStatus.NOT_STARTED:
        return {
          text: "Play",
          color: "bg-blue-500 hover:bg-blue-600",
          textColor: "text-white",
        };
      default:
        return {
          text: "Play",
          color: "bg-gray-500 hover:bg-gray-600",
          textColor: "text-white",
        };
    }
  }, [status]);

  return (
    <Button
      variant="default"
      className={`text-right w-20 ${buttonStyle.color} ${buttonStyle.textColor}`}
    >
      {buttonStyle.text}
    </Button>
  );
};

export default GameHistoryPlayButton;
