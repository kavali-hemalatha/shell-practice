#!/bin/bash

Fruits=("Apple" "Banana" "Cherry" "Date")

echo "Fruits are: ${Fruits[@]}"
echo "First fruit: ${Fruits[0]}"
echo "Second fruit: ${Fruits[1]}"
echo "Third fruit: ${Fruits[2]}"
echo "Fourth fruit: ${Fruits[3]}"
echo "Total number of fruits: ${#Fruits[@]}"   # # gives total number of elements in the array