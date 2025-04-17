import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import DailyGame from "./game/DailyGame";

const queryClient = new QueryClient();

function App() {
  return (
    <QueryClientProvider client={queryClient}>
      <DailyGame />
    </QueryClientProvider>
  );
}

export default App;
