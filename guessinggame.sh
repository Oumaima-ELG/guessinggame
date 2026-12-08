#!/usr/bin/env bash

# Count regular files in the directory from which the program is run.
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

target=$(count_files)
guess=""

echo "Guessing Game"
echo "How many files are in the current directory?"

while true; do
    read -r -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a non-negative integer."
        continue
    fi

    if (( guess < target )); then
        echo "Your guess is too low. Try again."
    elif (( guess > target )); then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! You guessed the correct number of files."
        break
    fi
done
