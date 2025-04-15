import { useEffect, useState } from "react";
import reactLogo from "./assets/react.svg";
import GameSession from "./game/GameSession";
import viteLogo from "/vite.svg";
import { Player } from "./models";

function App() {
  const [player, setPlayer] = useState({ name: "Konny" } as Player);

  useEffect(() => {
    fetch("http://localhost:3000/daily_player")
      .then((response) => {
        if (response.ok) {
          return response.json();
        }
      })
      .then((data) => {
        console.log(data);
        setPlayer(data);
      });
  }, []);
  return (
    <div className="flex flex-col items-center justify-center bg-background h-screen w-screen">
      <GameSession player={player} />
    </div>
  );
}

export default App;
