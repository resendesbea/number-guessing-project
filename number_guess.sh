#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=postgres -t --no-align -c"

NUMBER=$(( RANDOM % 1000 ))
echo $NUMBER

echo "Enter your username:"
read USERNAME
CHECK_DATABASE=$($PSQL "SELECT username FROM users WHERE username='$USERNAME'")
NUMBER_OF_GUESSES=1
if [[ -z $CHECK_DATABASE ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  ADD_USER=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
else
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
  BEST_GAME=$($PSQL "SELECT MIN(number_of_guesses) FROM games WHERE user_id=$USER_ID")
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$USER_ID")
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi
echo -e "\nGuess the secret number between 1 and 1000:"
read GUESS
while [[ $GUESS != $NUMBER ]]
do
  if [[ ! "$GUESS" =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    read GUESS
    (( NUMBER_OF_GUESSES++ ))
  elif [[ $GUESS < $NUMBER ]]
  then
    echo "It's higher than that, guess again:"
    read GUESS
    (( NUMBER_OF_GUESSES++ ))
  elif [[ $GUESS > $NUMBER ]]
  then
    echo "It's lower than that, guess again:"
    read GUESS
    (( NUMBER_OF_GUESSES++ ))
  fi
done
echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $NUMBER. Nice job!"
ADD_GAME=$($PSQL "INSERT INTO games(user_id, number_of_guesses) VALUES($USER_ID, $NUMBER_OF_GUESSES)")
  
