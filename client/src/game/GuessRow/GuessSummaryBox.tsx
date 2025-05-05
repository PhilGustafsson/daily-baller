import { HTMLAttributes, useMemo } from "react";

export enum GuessSummaryBoxType {
  CORRECT,
  PARTIALLY_CORRECT,
  INCORRECT,
  NONE,
}

interface GuessSummaryBoxProps extends HTMLAttributes<HTMLDivElement> {
  title: string;
  type: GuessSummaryBoxType;
}

const GuessSummaryBox = ({
  type,
  title,
  className,
  ...props
}: GuessSummaryBoxProps) => {
  const backgroundColor = useMemo(() => {
    switch (type) {
      case GuessSummaryBoxType.CORRECT:
        return "bg-correct";
      case GuessSummaryBoxType.PARTIALLY_CORRECT:
        return "bg-partially-correct";
      case GuessSummaryBoxType.INCORRECT:
        return "bg-incorrect";
      case GuessSummaryBoxType.NONE:
      default:
        return "bg-none";
    }
  }, [type]);

  return (
    <div className="w-1/6 px-1 h-full">
      <h2 className="flex flex-col items-center font-bold sm:text-sm md:text-lg text-white">
        {title}
      </h2>
      <div
        className={`w-full h-[80%] py-2 border-2 text-white border-white rounded-lg flex flex-row justify-center items-center ${backgroundColor} ${className}`}
        {...props}
      >
        {props.children}
      </div>
    </div>
  );
};

export default GuessSummaryBox;
