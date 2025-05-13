import { Link } from "react-router";

const AppBar = () => {
  return (
    <div className="bg-primary w-[100%] h-14">
      <div className="flex items-center justify-between px-4 h-full">
        <Link to="/">
          <h1 className="text-white text-xl font-bold">Daily Baller</h1>
        </Link>
      </div>
    </div>
  );
};
export default AppBar;
