#!/usr/bin/env bash
# How many times was each colour lit? Biggest count first.
set -eu
cd "$(dirname "$0")"

cut -d ' ' -f 2 lights.log | sort | uniq -c | sort -rn
