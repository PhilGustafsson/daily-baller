import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { Outlet } from "react-router";
import AppBar from "./layout/AppBar";

const queryClient = new QueryClient();

function App() {
  return (
    <QueryClientProvider client={queryClient}>
      <AppBar />
      <div className="flex flex-col items-center justify-start bg-background h-screen mx-auto text-primary mt-10 2xl:w-[40vw] xl:w-[50vw] lg:w-[75vw] sm:w-[100vw] md:w-[100vw]">
        <Outlet />
      </div>
    </QueryClientProvider>
  );
}

export default App;
