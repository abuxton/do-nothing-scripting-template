#!/usr/bin/env bash
# Test a traffic light
#   ./examples/02-development-traffic-light/teach.sh --help      what's covered, modes, keys
#   ./examples/02-development-traffic-light/teach.sh --dry-run   read the whole lesson, run nothing
#   ./examples/02-development-traffic-light/teach.sh             do it, step by step
LESSON="$(cd "$(dirname "$0")" && pwd)"
cd "$LESSON" || exit 1
until [ -f do-nothing/do-nothing.sh ] || [ "$PWD" = / ]; do cd ..; done
. do-nothing/do-nothing.sh || exit 1

DN_TITLE="Test a traffic light"
DN_DESC="Write the rules of a UK traffic light as a function, test it, then break it on purpose and watch the test catch it. Covers, in Python:
- functions
- dictionaries
- unit tests"

dn_steps() {
  # ── Part 1: the idea ───────────────────────────────────────────────
  explain "What we're building" \
"A UK traffic light goes round in this order:
1. red
2. red and amber
3. green
4. amber
Then it's red again. We'll write one function: give it the light that's on now, and it gives back the next one. No wires yet: working out the rules first makes the electronics easier."

  cmd "Check you have Python 3" \
"The lesson uses only what comes with Python, so there is nothing to install." \
"python3 --version"

  # ── Part 2: see it work ────────────────────────────────────────────
  cmd "Run the traffic light" \
"NEXT is a dictionary: look up a word, get another word back. next_light() does the lookup. You should see five lines, starting and ending with red." \
"$(show_and_run "python3" lights.py)"

  # ── Part 3: prove it works ─────────────────────────────────────────
  cmd "Run the tests" \
"A test says what the right answer is, so the computer can check it every time. You should see 'Ran 3 tests' and OK." \
"$(show_and_run "python3" test_lights.py)"

  manual "Break it on purpose" \
"Open $LESSON/lights.py. In NEXT, change the line for \"green\" so that it goes straight to \"red\". Save the file. On a real road that change would be dangerous, and it's only one word."

  cmd "Watch the tests catch it" \
"You should see FAILED, and the lesson should report 'exited with 1'. Read the lines starting with AssertionError: they show what the code said and what the test expected." \
"python3 $LESSON/test_lights.py"

  manual "Put it right" \
"Change \"green\" back so that it goes to \"amber\", and save."

  cmd "Check it's fixed" \
"You should see OK again." \
"python3 $LESSON/test_lights.py"

  # ── Part 4: wrap up ────────────────────────────────────────────────
  explain "Recap" \
"What you did:
- put the rules in one function
- wrote down the right answers as tests
- saw a test catch a mistake
Try next: add a flashing amber for a pelican crossing, and write its test first."
}

dn_main "$@"
