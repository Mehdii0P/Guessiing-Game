#!/usr/bin/env bash

count_files() {
  # Count non-hidden regular files in the current directory
  local n=0 f
  for f in *; do
    if [[ -f "$f" ]]; then
      n=$((n + 1))
    fi
  done
  echo "$n"
}

target=$(count_files)
guess=-1

echo "How many files are in the current directory?"

while [[ $guess -ne $target ]]; do
  read -r -p "Enter your guess: " guess || exit 1

  if ! [[ $guess =~ ^[0-9]+$ ]]; then
    echo "Please enter a non-negative integer."
    guess=-1
    continue
  fi
  guess=$((10#$guess))

  if [[ $guess -lt $target ]]; then
    echo "Your guess is too low. Try again."
  elif [[ $guess -gt $target ]]; then
    echo "Your guess is too high. Try again."
  fi
done

echo "Congratulations! $target is the correct number of files."
