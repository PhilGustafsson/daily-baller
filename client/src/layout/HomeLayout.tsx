import { Link } from "react-router";

const HomeLayout = () => {
  const todaysDate = new Date().toISOString().split("T")[0]; // Format: YYYY-MM-DD;

  return (
    <div className="flex flex-col items-center text-white">
      <h1 className="text-4xl font-bold">Welcome to Daily Baller</h1>
      <p className="mt-4 text-lg">Select a game mode to start playing ⚽</p>
      <div className="mt-8">
        <Link
          to={`/daily/${todaysDate}`}
          className="bg-primary hover:bg-primary-800 text-white font-bold py-2 px-4 rounded"
        >
          Daily Game
        </Link>
        <Link
          to="/"
          className="ml-4 bg-gray-300 hover:bg-gray-300 text-white font-bold py-2 px-4 rounded"
        >
          Endless (N/A)
        </Link>
      </div>
    </div>
  );
};

export default HomeLayout;
