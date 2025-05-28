import GameHistory from "@/components/profile/GameHistory";
import { useAuth0, withAuthenticationRequired } from "@auth0/auth0-react";
import { useState } from "react";
import { Button } from "@/components/ui/button";
import UserStats from "@/components/profile/UserStats";

const ProfileLayout = () => {
  const { isAuthenticated, user } = useAuth0();
  const [selectedTab, setSelectedTab] = useState("history");

  if (!isAuthenticated) {
    return <>not auth</>;
  }

  return (
    <div className="flex flex-col items-center text-white">
      <h1 className="text-4xl font-bold mb-4">{user?.name}</h1>
      <div className="bg-gray-700 p-[3px] rounded-lg mb-4">
        <Button
          className={
            `w-[150px] text-center` +
            (selectedTab === "history" ? " bg-primary-700" : "")
          }
          variant="ghost"
          onClick={() => setSelectedTab("history")}
        >
          History
        </Button>
        <Button
          className={
            `w-[150px] text-center` +
            (selectedTab === "stats" ? " bg-primary-700" : "")
          }
          variant="ghost"
          onClick={() => setSelectedTab("stats")}
        >
          Stats
        </Button>
      </div>

      {selectedTab === "history" ? (
        <GameHistory />
      ) : selectedTab === "stats" ? (
        <UserStats />
      ) : (
        <></>
      )}
    </div>
  );
};

export default withAuthenticationRequired(ProfileLayout, {
  onRedirecting: () => <></>,
});
