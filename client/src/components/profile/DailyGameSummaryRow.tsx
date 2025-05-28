import { DailyGameStatus, DailyGameSummary } from "@/models";
import { stat } from "fs";

const DailyGameSummaryRow = ({
  amountOfGuesses,
  date,
  status,
}: DailyGameSummary) => {
  return (
    <div className="flex flex-row space-x-10">
      <div>{date}</div>
      <div>{amountOfGuesses} / 10</div>
      <div>{status}</div>
    </div>
  );
};

export default DailyGameSummaryRow;
