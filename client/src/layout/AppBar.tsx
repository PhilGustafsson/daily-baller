import LoginButton from "@/components/LoginButton";
import LogoutButton from "@/components/LogoutButton";
import { useAuth0 } from "@auth0/auth0-react";
import { FaChartLine } from "react-icons/fa6";
import { IoGitBranchSharp } from "react-icons/io5";
import { Link } from "react-router";

const AppBar = () => {
  const { user, isAuthenticated } = useAuth0();

  return (
    <div className="bg-primary-700 w-[100%] h-14">
      <div className="flex items-center justify-between px-4 h-full">
        <Link to="/">
          <h1 className="text-white text-xl font-bold">Daily Baller</h1>
        </Link>
        {isAuthenticated && user ? (
          <div className="flex items-center">
            <Link to="/profile" className="flex items-center">
              <FaChartLine size={28} className="mr-2" />
              <img
                src={user.picture}
                alt={user.name}
                className="w-10 h-10 rounded-full"
              />
            </Link>
            <div className="ml-2">
              <LogoutButton />
            </div>
          </div>
        ) : (
          <LoginButton />
        )}
      </div>
    </div>
  );
};
export default AppBar;
