interface StatBoxProps {
  title: string;
  value: string | number;
  icon: React.ReactNode;
  color: string;
}

const StatBox = ({ title, value, icon, color }: StatBoxProps) => {
  return (
    <div
      className={`flex flex-col items-center justify-center p-4 rounded-lg shadow-md ${color}`}
    >
      <div className="mt-1">{icon}</div>
      <div className="text-sm">{title}</div>
      <div className="text-xl font-bold">{value}</div>
    </div>
  );
};
export default StatBox;
