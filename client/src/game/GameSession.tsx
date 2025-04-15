import { Player } from "../models";

interface GameSessionProps {
  player: Player;
}

const GameSession = ({ player }: GameSessionProps) => {
  return <div>{player.name}</div>;
};

export default GameSession;
