import GameSession from "@/game/GameSession";
import { useQuery } from "@tanstack/react-query";
import { fetchDailyPlayer } from "../fetch";
import { useParams } from "react-router";

const DailyGameLayout = () => {
  const { date } = useParams() as { date: string };

  const { isLoading, data } = useQuery({
    queryKey: ["daily_player", date],
    queryFn: () => fetchDailyPlayer(date),
  });

  const renderLoading = () => {
    return <div>Loading...</div>;
  };

  const renderContent = () => {
    return <GameSession correctPlayer={data!} date={date} />;
  };

  return <>{isLoading ? renderLoading() : renderContent()}</>;
};

export default DailyGameLayout;
