import { Player } from "@/models";
import { get } from "http";
import { useMemo } from "react";

interface PlayerAvatarProps {
  player: Player;
  showName?: boolean;
  variant?: "small" | "medium" | "large";
}

const PlayerAvatar = ({
  player,
  showName = true,
  variant = "medium",
}: PlayerAvatarProps) => {
  const imgSize = useMemo(() => {
    switch (variant) {
      case "small":
        return "h-10 w-10 lg:w-16 lg:h-16";
      case "medium":
        return "h-16 w-16 lg:w-24 lg:h-24";
      case "large":
        return "h-30 w-30 lg:w-38 lg:h-38";
      default:
        return "h-16 w-16 lg:w-24 lg:h-24";
    }
  }, [variant]);

  return (
    <div className="flex flex-col items-center ">
      <img
        src={player.imageUrl}
        alt={player.name}
        className={`rounded-full ${imgSize}`}
      />
      {showName && (
        <h2 className="sm:text-xs lg:text-lg text-white font-bold text-center">
          {player.name}
        </h2>
      )}
    </div>
  );
};

export default PlayerAvatar;
