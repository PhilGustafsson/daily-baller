import { fetchHistory } from "@/fetch";
import { useAuth0 } from "@auth0/auth0-react";
import { useQuery } from "@tanstack/react-query";
import DailyGameSummaryRow from "./DailyGameSummaryRow";
import {
  Table,
  TableBody,
  TableCaption,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "../ui/table";
import { Link } from "react-router";
import { Button } from "../ui/button";
import GameHistoryPlayButton from "./GameHistoryPlayButton";
import { useCallback, useMemo } from "react";
import { DailyGameStatus } from "@/models";

const GameHistory = () => {
  const { user, getAccessTokenSilently } = useAuth0();

  const { data, isLoading } = useQuery({
    queryKey: ["history", user?.sub],
    queryFn: () => fetchHistory(getAccessTokenSilently),
  });

  if (isLoading) {
    return <div className="text-white">Loading...</div>;
  }

  return (
    <>
      <Table>
        <TableHeader>
          <TableRow>
            <TableHead className="text-center">Date</TableHead>
            <TableHead className="w-[300px] text-center">Guesses</TableHead>
            <TableHead className="text-center">Status</TableHead>
          </TableRow>
        </TableHeader>
        <TableBody>
          {data!.map((game) => (
            <TableRow key={game.date}>
              <TableCell className="font-medium">{game.date}</TableCell>
              <TableCell className="text-center">
                {game.amountOfGuesses} / 10 {getStatusEmoji(game.status)}
              </TableCell>
              <TableCell className="flex justify-end">
                <Link to={`/daily/${game.date}`}>
                  <GameHistoryPlayButton status={game.status} />
                </Link>
              </TableCell>
            </TableRow>
          ))}
        </TableBody>
      </Table>
    </>
  );
};

export default GameHistory;

const getStatusEmoji = (status: DailyGameStatus) => {
  switch (status) {
    case DailyGameStatus.WON:
      return "✅";
    case DailyGameStatus.IN_PROGRESS:
      return "⏳";
    case DailyGameStatus.LOST:
      return "❌";
    case DailyGameStatus.NOT_STARTED:
      return "⚽";
  }
};
