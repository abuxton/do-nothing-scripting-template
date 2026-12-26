#!/usr/bin/env bash
# Count things with a pipeline
#   ./examples/01-scripting-traffic-log/teach.sh --help      what's covered, modes, keys
#   ./examples/01-scripting-traffic-log/teach.sh --dry-run   read the whole lesson, run nothing
#   ./examples/01-scripting-traffic-log/teach.sh             do it, step by step
LESSON="$(cd "$(dirname "$0")" && pwd)"
cd "$LESSON" || exit 1
until [ -f do-nothing/do-nothing.sh ] || [ "$PWD" = / ]; do cd ..; done
. do-nothing/do-nothing.sh || exit 1

DN_TITLE="Count things with a pipeline"
DN_DESC="Turn a log file into a summary, one command at a time, then save the commands as a script. Covers:
- grep, to find lines
- cut, to keep part of a line
- sort and uniq, to count repeats
- pipes
- arguments
- exit codes"

dn_steps() {
  # ── Part 1: the idea ───────────────────────────────────────────────
  explain "The problem" \
"A traffic light wrote down every change it made: the time, then the colour. How often was each colour lit? Counting by hand works once. A script works every time."

  cmd "Look at the data first" \
"Always look before you count. head shows the first lines. Each line has:
1. a time
2. a space
3. a colour" \
"head -n 5 $LESSON/lights.log"

  # ── Part 2: one command at a time ──────────────────────────────────
  cmd "Count one colour" \
"grep finds the lines that contain 'green', and -c counts them instead of printing them. You should see 4." \
"grep -c green $LESSON/lights.log"

  cmd "Keep only the colours" \
"cut splits each line at the space (-d ' ') and keeps the second piece (-f 2). The times are gone." \
"cut -d ' ' -f 2 $LESSON/lights.log"

  cmd "Join commands with a pipe" \
"The | sends one command's output into the next. uniq -c counts repeats, but only when they are next to each other, so sort has to go first." \
"cut -d ' ' -f 2 $LESSON/lights.log | sort | uniq -c"

  # ── Part 3: make it a script ───────────────────────────────────────
  cmd "Save the pipeline as a script" \
"The same pipeline in a file. A second sort puts the biggest count first: -n compares numbers, -r reverses. Amber should win with 8, because it lights twice in every cycle." \
"$(show_and_run "bash" 01_summary.sh)"

  ask COLOUR "Pick a colour" \
"The next script takes a colour as an argument: a value you give it on the command line." "red"

  cmd "Give the script an argument" \
"Inside the script, \$1 is the first thing you typed after its name. A colour that isn't in the log makes it stop with an error." \
"$(show_and_run "bash" 02_when.sh "$(dn_q "$COLOUR")")"

  cmd "Make it fail on purpose" \
"There's no blue light, so this should say so, and the lesson should report 'exited with 1'. Every command ends with a number: 0 means it worked, anything else means it didn't. That is how scripts know when to stop." \
"bash $LESSON/02_when.sh blue"

  # ── Part 4: wrap up ────────────────────────────────────────────────
  explain "Recap" \
"This order works for almost any script:
1. Look at the data.
2. Build a pipeline, one command at a time.
3. Only then, write the script.
Try next: make 01_summary.sh take the log file's name as an argument."
}

dn_main "$@"
