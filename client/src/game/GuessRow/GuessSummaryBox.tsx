import { HTMLAttributes, useMemo } from "react";
import arrow from "../../assets/arrow.svg";

export enum GuessSummaryBoxType {
  CORRECT,
  PARTIALLY_CORRECT,
  INCORRECT,
  NONE,
}

export enum ArrowDirection {
  UP,
  DOWN,
  NONE,
}

interface GuessSummaryBoxProps extends HTMLAttributes<HTMLDivElement> {
  title: string;
  arrowDirection?: ArrowDirection;
  type: GuessSummaryBoxType;
}

const GuessSummaryBox = ({
  type,
  title,
  arrowDirection = ArrowDirection.NONE,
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

  const arrowStyling = useMemo(() => {
    switch (arrowDirection) {
      case ArrowDirection.UP:
        return "mb-2 opacity-50";
      case ArrowDirection.DOWN:
        return "mt-2  opacity-50 rotate-180";
      case ArrowDirection.NONE:
      default:
        return "opacity-0";
    }
  }, [arrowDirection]);

  return (
    <div className="w-1/6 px-1 h-full">
      <h2 className="flex flex-col items-center font-bold sm:text-sm md:text-lg text-white">
        {title}
      </h2>
      <div
        className={` w-full h-[80%] py-2 border-2 text-white border-white rounded-lg flex flex-row justify-center items-center ${backgroundColor} ${className} `}
        {...props}
      >
        <img
          src={arrow}
          alt="Arrow Up"
          className={`absolute w-20 h-20 ${arrowStyling}`}
        />
        <div className="z-0 text-xl text-shadow-xs text-shadow-black">
          {props.children}
        </div>
      </div>
    </div>
  );
};

export default GuessSummaryBox;
