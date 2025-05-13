const SearchBar = () => {
  interface HandleSubmitEvent extends React.FormEvent<HTMLFormElement> {}

  const handleSubmit = (e: HandleSubmitEvent): void => e.preventDefault();

  return (
    <header className="flex items-center w-full">
      <form
        onSubmit={(e) => {
          handleSubmit(e);
        }}
        className="flex items-center"
      ></form>
      chips
    </header>
  );
};

export default SearchBar;
