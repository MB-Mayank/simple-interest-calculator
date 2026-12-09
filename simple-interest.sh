#!/bin/bash
# Calculate simple interest using principal, annual percentage rate and years.
read -r -p "Enter the principal: " p
read -r -p "Enter rate of interest per year: " r
read -r -p "Enter time period in years: " t
for value in "$p" "$r" "$t"; do
  if ! [[ "$value" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo "Please enter non-negative numeric values." >&2
    exit 1
  fi
done
awk -v p="$p" -v r="$r" -v t="$t" 'BEGIN {printf "The simple interest is: %.2f\n", p*r*t/100}'
