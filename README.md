# TDDD27_2025_emiho191_phigu187

Project Screencast: https://www.youtube.com/watch?v=rsQfyVYJGgY

Emil (emiho191) Screencast - https://www.youtube.com/watch?v=q-nxeEOQbEw

Philip (phigu187) Screencast - https://youtu.be/Zao7KuYxVw0 

## Project specification

### Functional

We aspire to create a daily game, similar to wordle, gamedle, loldle and many others. The objective for our game is guess a specific football player, where there is a new player for each day.

The process of the game will be the follow.

- The player starts by guessing a footballer, for example Leonel Messi.
- If the player is not Leonel Messi, the application will provide clues that will compare the correct player to Leonel Messi, in different areas of football. For example, country, league, world cup titles, age, etc.
- If the player guesses the correct player they win!

Everyone should be able to play the daily game. But if a player wants to play the game from previous days they have to register an account.

If a player is signed in. They will also be able to see their guessing stats for each day and also have stats for their average guesses etc.

The site will also save guessing data from all users. Averague guesses etc.

### Technological

#### Client

The client frameworks that we are gonna use for this application is
React, using Typescript. We will use Vite to build the client.

TailwindCSS will be used for styling the client.

For simple components we will look at shadcn.ui which is a minimal ui component library.

For data fetching we use Tanstack-Query (formerly React-Query).

#### Server

For the database. We will use PostgreSQL.

We will also create an Express.js backend. Which will communicate with our postgreSQL database. We will use Drizzle ORM to handle communication with the database.
