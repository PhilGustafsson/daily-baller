import GameSession from "./GameSession";
import { useQuery } from "@tanstack/react-query";
import { fetchDailyPlayer } from "../fetch";

const DailyGame = () => {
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
    return <GameSession correctPlayer={data!} />;
  };

  return (
    <div className="flex flex-col items-center justify-start bg-background h-screen mx-auto text-primary mt-10 2xl:w-[40vw] xl:w-[50vw] lg:w-[75vw] sm:w-[100vw] md:w-[100vw]">
      {isLoading ? renderLoading() : renderContent()}
    </div>
  );
};

export default DailyGame;
