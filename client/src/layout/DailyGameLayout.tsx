import GameSession from "@/game/GameSession";
import { useQuery } from "@tanstack/react-query";
import { fetchDailyPlayer } from "../fetch";

const DailyGameLayout = () => {
  const today = new Date();
  const date = today.toISOString().split("T")[0]; // Format: YYYY-MM-DD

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
