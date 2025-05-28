import { fetchStats } from "@/fetch";
import { useQuery } from "@tanstack/react-query";
import { useAuth0 } from "@auth0/auth0-react";
import {
  Table,
  TableBody,
  TableCaption,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "../ui/table";

const UserStats = () => {
  const { user, getAccessTokenSilently } = useAuth0();
  const { data, isLoading } = useQuery({
    queryKey: ["stats", user?.sub],
    queryFn: () => fetchStats(getAccessTokenSilently),
  });

  if (isLoading) {
    return <div className="text-white">Loading...</div>;
  }

  return (
    <div>
      <Table>
        <TableHeader>
          <TableRow>
            <TableHead className="w-[300px] text-left text-secondary-600">
              Stat
            </TableHead>
            <TableHead className="w-[150px] text-right text-secondary-600">
              Value
            </TableHead>
          </TableRow>
        </TableHeader>
        <TableBody>
          <TableRow>
            <TableCell className="font-medium">Games Started</TableCell>
            <TableCell className="text-right">{data!.totalGames}</TableCell>
          </TableRow>
          <TableRow>
            <TableCell className="font-medium">Games Won</TableCell>
            <TableCell className="text-right">{data!.wonGames}</TableCell>
          </TableRow>
          <TableRow>
            <TableCell className="font-medium">Win Rate</TableCell>
            <TableCell className="text-right">
              {Math.round(data!.winRate)}%
            </TableCell>
          </TableRow>
          <TableRow>
            <TableCell className="font-medium">
              Average Amount of Guesses
            </TableCell>
            <TableCell className="text-right">
              {data?.averageGuessesPerGame}
            </TableCell>
          </TableRow>

          <TableRow>
            <TableCell className="font-medium">Total Guesses</TableCell>
            <TableCell className="text-right">
              {data!.totalFinishedGuesses}
            </TableCell>
          </TableRow>
        </TableBody>
      </Table>
    </div>
  );
};

export default UserStats;
