#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

tail -n +2 games.csv | while IFS=, read -r year round winner opponent winner_goals opponent_goals
do
test=$($PSQL "SELECT name FROM teams WHERE name = '$winner';")
if [[ ! $test ]]
then
test=$($PSQL "INSERT INTO teams(name) VALUES ('$winner');")
fi
test=$($PSQL "SELECT name FROM teams WHERE name = '$opponent';")
if [[ ! $test ]]
then
test=$($PSQL "INSERT INTO teams(name) VALUES ('$opponent');")
fi
winner=$($PSQL "SELECT team_id FROM teams WHERE name = '$winner';")
opponent=$($PSQL "SELECT team_id FROM teams WHERE name = '$opponent';")
test=$($PSQL "INSERT INTO games(year,round,winner_goals,opponent_goals,opponent_id,winner_id) VALUES ($year,'$round',$winner_goals,$opponent_goals,$opponent,$winner);")
done