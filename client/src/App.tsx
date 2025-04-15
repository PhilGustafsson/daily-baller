import { useState } from "react";
import reactLogo from "./assets/react.svg";
import viteLogo from "/vite.svg";

function App() {
  const [count, setCount] = useState(0);

  return (
    <div className="flex flex-col items-center justify-center bg-background h-screen w-screen">
      <button
        className="bg-gradient-to-r from-primary to-primary-900 font-bold py-2 px-4 rounded text-white hover:primary-700"
        onClick={() => setCount((count) => count + 1)}
      >
        count is {count}
      </button>
    </div>
  );
}

export default App;
