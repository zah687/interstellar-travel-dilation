#!/usr/bin/env bash
set -euo pipefail

echo "Compiling travel.c and test_travel.c..."
gcc -Wall -Wextra -Werror -O2 travel.c -lm -o travel
gcc -Wall -Wextra -Werror -O2 test_travel.c -o test_travel

echo "Running C tests..."
./test_travel

echo "Cleaning up test binary..."
rm -f test_travel
