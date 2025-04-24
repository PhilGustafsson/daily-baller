export enum GuessSummaryBoxType {
  CORRECT,
  PARTIALLY_CORRECT,
  INCORRECT,
  NONE,
}

interface GuessSummaryBoxProps {
  type: GuessSummaryBoxType;
}

const GuessSummaryBox = ({ type }: GuessSummaryBoxProps) => {
  return <div className="bg-primary w-[200px] h-[200px]">{type}</div>;
};

export default GuessSummaryBox;
