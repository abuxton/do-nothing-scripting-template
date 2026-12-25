#!/usr/bin/env bash
# When was one colour lit?   Usage: ./02_when.sh COLOUR
set -eu
cd "$(dirname "$0")"

colour="${1:?which colour? Try: ./02_when.sh red}"

if ! grep -q " $colour$" lights.log; then    # $ means the end of the line
  echo "No $colour light in the log" >&2      # >&2 sends it to the error output
  exit 1
fi

echo "$colour was lit at:"
grep " $colour$" lights.log | cut -d ' ' -f 1
