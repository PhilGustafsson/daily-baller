import PlayerAvatar from "@/components/PlayerAvatar";
import {
  DialogHeader,
  DialogTitle,
  Dialog,
  DialogContent,
} from "@/components/ui/dialog";
import { Player } from "@/models";
import { DialogDescription } from "@radix-ui/react-dialog";
import { useEffect, useMemo, useState } from "react";
import GuessTracker from "./GuessTracker";
import StatBox from "@/components/StatBox";
import { IoShareSocialSharp } from "react-icons/io5";
import { IoMdTrophy } from "react-icons/io";
import { FaChartColumn, FaChartLine } from "react-icons/fa6";
import { Button } from "@/components/ui/button";
import { toast } from "sonner";
import Confetti from "react-confetti";
import { useQuery } from "@tanstack/react-query";
import { fetchDailyGameStats } from "@/fetch";
import { LoaderCircle } from "lucide-react";

interface GameSummaryModalProps {
  isOpen: boolean;
  correctPlayer: Player;
  hasWon: boolean;
  guessCount: number;
  onOpenChange: (open: boolean) => void;
  maxGuesses: number;
  date: string;
}
const GameSummaryModal = ({
  isOpen,
  correctPlayer,
  hasWon,
  guessCount,
  onOpenChange,
  maxGuesses,
  date,
}: GameSummaryModalProps) => {
  const { data: dailyGameStats, isLoading: isLoadingDailyGameStats } = useQuery(
    {
      queryKey: ["stats", date],
      queryFn: () => fetchDailyGameStats(date),
    }
  );
  const modalTextContent = useMemo(() => {
    let content = {
      title: "",
      description: "Todays player was:",
      guessCountText: "",
    };
    if (hasWon) {
      content.title = "🎉 Congratulations 🎉";
      content.guessCountText = `You got it in ${guessCount} out of ${maxGuesses} guesses!`;
    } else {
      content.title = "🥺 Game Over 🥺";
      content.guessCountText = `Try again tomorrow!`;
    }
    return content;
  }, [hasWon]);

  const [isConfettiActive, setIsConfettiActive] = useState(false);

  useEffect(() => {
    if (isOpen && hasWon) {
      setIsConfettiActive(true);
    }
  }, [hasWon, isOpen]);

  return (
    <>
      <Dialog open={isOpen} onOpenChange={onOpenChange}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle className="text-center text-2xl font-bold">
              {modalTextContent?.title}
            </DialogTitle>
            <DialogDescription className="text-center text-lg font-semibold">
              {modalTextContent?.description}
            </DialogDescription>
            <PlayerAvatar player={correctPlayer} variant="large" />
            <div className="mx-auto mt-2">
              <GuessTracker
                guessCount={guessCount}
                maxGuesses={maxGuesses}
                hasWon={hasWon}
              />
            </div>
            <h2 className="text-center text-lg font-bold mt-0">
              {modalTextContent?.guessCountText}
            </h2>
          </DialogHeader>
          <hr className="border-white opacity-40" />
          <div className="flex flex-col gap-3">
            <div className="grid grid-cols-3 sm:grid-cols-3 gap-4">
              <>
                <StatBox
                  icon={<FaChartLine size={28} />}
                  color="bg-secondary-800 "
                  title="Average guesses"
                  value={dailyGameStats?.averageGuesses.toFixed(2) || "N/A"}
                />
                <StatBox
                  icon={<FaChartColumn size={28} />}
                  color="bg-amber-400"
                  title="Total players"
                  value={dailyGameStats?.totalPlayers || "N/A"}
                />
                <StatBox
                  icon={<IoMdTrophy size={28} />}
                  color="bg-purple-500"
                  title="Players won"
                  value={dailyGameStats?.playersWon || "N/A"}
                />
              </>
            </div>
          </div>

          <Button
            className="bg-primary-700 text-white pointer-events-auto"
            onClick={() => {
              navigator.clipboard.writeText(window.location.href);
              toast.success("Link copied to clipboard!");
            }}
          >
            <IoShareSocialSharp /> Share
          </Button>
        </DialogContent>
      </Dialog>
      <Confetti
        run={isConfettiActive}
        recycle={false}
        numberOfPieces={350}
        onConfettiComplete={() => {
          setIsConfettiActive(false);
        }}
        gravity={0.2}
        tweenDuration={2500}
      />
    </>
  );
};

export default GameSummaryModal;
