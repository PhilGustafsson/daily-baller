import LoginButton from "@/components/LoginButton";
import LogoutButton from "@/components/LogoutButton";
import { useAuth0 } from "@auth0/auth0-react";
import { Link } from "react-router";

const AppBar = () => {
  const { user, isAuthenticated } = useAuth0();

  console.log(user?.sub);

  return (
    <div className="bg-primary w-[100%] h-14">
      <div className="flex items-center justify-between px-4 h-full">
        <Link to="/">
          <h1 className="text-white text-xl font-bold">Daily Baller</h1>
        </Link>
        {isAuthenticated && user ? (
          <div className="flex items-center">
            <img
              src={user.picture}
              alt={user.name}
              className="w-10 h-10 rounded-full"
            />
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
