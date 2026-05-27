#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

#check if argument is empty
if [[ -z $1 ]]
then
  echo Please provide an element as an argument.
  exit
fi

if [[ $1 =~ ^[0-9]+$ ]]
then
  ELEM=$($PSQL "select name from elements where atomic_number = $1")
else
  ELEM=$($PSQL "select name from elements where symbol = '$1' or name = '$1'")
fi
if [[ -z $ELEM ]]
then
  echo "I could not find that element in the database."
else
  #get different properties
  NUM=$($PSQL "select atomic_number from elements where name = '$ELEM'")
  SYM=$($PSQL "select symbol from elements where name = '$ELEM'")
  MASS=$($PSQL "select atomic_mass from properties where atomic_number = $NUM")
  MP=$($PSQL "select melting_point_celsius from properties where atomic_number = $NUM")
  BP=$($PSQL "select boiling_point_celsius from properties where atomic_number = $NUM")
  TYPE_ID=$($PSQL "select type_id from properties where atomic_number = $NUM")
  if [[ $TYPE_ID = 1 ]]
  then
    TYPE='metal'
  elif [[ $TYPE_ID = 2 ]]
  then
    TYPE='nonmetal'
  elif [[ $TYPE_ID = 3 ]]
  then
    TYPE='metalloid'
  fi
  echo "The element with atomic number $NUM is $ELEM ($SYM). It's a $TYPE, with a mass of $MASS amu. $ELEM has a melting point of $MP celsius and a boiling point of $BP celsius."
fi