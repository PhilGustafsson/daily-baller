import { createBrowserRouter, RouterProvider } from "react-router";
import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import "./app.css";
import App from "./App.tsx";
import DailyGameLayout from "./layout/DailyGameLayout.tsx";
import HomeLayout from "./layout/HomeLayout.tsx";
import { Auth0Provider } from "@auth0/auth0-react";
import ProfileLayout from "./layout/ProfileLayout.tsx";

const router = createBrowserRouter([
  {
    path: "/",
    element: <App />,
    children: [
      {
        path: "/",
        element: <HomeLayout />,
      },
      {
        path: "/daily/:date",
        element: <DailyGameLayout />,
      },
      {
        path: "/profile",
        element: <ProfileLayout />,
      },
    ],
  },
]);

createRoot(document.getElementById("root")!).render(
  <StrictMode>
    <Auth0Provider
      domain="dev-daily-baller.eu.auth0.com"
      clientId="KSoEFfri7QhPlRnVb4VyYKtzwuLwEItD"
      authorizationParams={{
        audience: "https://daily-baller.example.com",
        redirect_uri: window.location.origin,
      }}
    >
      <RouterProvider router={router} />
    </Auth0Provider>
  </StrictMode>
);
