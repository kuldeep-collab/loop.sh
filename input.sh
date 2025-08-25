#!/bin/bash

# Ask user how many elements to store
read -p "How many items do you want to enter? " count

# Declare an empty array
declare -a items

# Take input from the user
for (( i=0; i<$count; i++ ))
do
    read -p "Enter item $((i+1)): " value
    items[$i]=$value
done

# Display array elements
echo "You entered:"
for item in "${items[@]}"
do
    echo "$item"
done
