#!/usr/bin/env bash
# {{TITLE}}
#   ./{{FOLDER}}/teach.sh --help      what's covered, modes, keys
#   ./{{FOLDER}}/teach.sh --dry-run   read the whole lesson, run nothing
#   ./{{FOLDER}}/teach.sh             do it, step by step
LESSON="$(cd "$(dirname "$0")" && pwd)"
cd "$LESSON" || exit 1
until [ -f do-nothing/do-nothing.sh ] || [ "$PWD" = / ]; do cd ..; done
. do-nothing/do-nothing.sh || exit 1

DN_TITLE="{{TITLE}}"
DN_DESC="TODO: one or two sentences on what this lesson covers."

dn_steps() {
  # ── Part 1: the idea ───────────────────────────────────────────────
  explain "What we're building" \
"TODO: what the program does, with one example of what goes in and what comes out."

  cmd "Check you have Python 3" \
"The lesson uses only what comes with Python, so there is nothing to install." \
"python3 --version"

  # ── Part 2: see it work ────────────────────────────────────────────
  cmd "Run the first version" \
"TODO: what to look for in the code, and what you should see." \
"$(show_and_run "python3" main.py)"

  # ── Part 3: prove it works ─────────────────────────────────────────
  cmd "Run the tests" \
"A test says what the right answer is, so the computer can check it every time. You should see OK." \
"$(show_and_run "python3" test_main.py)"

  manual "Break it on purpose" \
"Open $LESSON/main.py. TODO: a one-line change that makes a test fail."

  cmd "Watch the test catch it" \
"You should see FAILED this time, with the answer the test expected and the one it got." \
"python3 $LESSON/test_main.py"

  manual "Put it right" \
"Undo your change, save, and run the tests again until you see OK."

  # ── Part 4: wrap up ────────────────────────────────────────────────
  explain "Recap" \
"TODO: what the learner now knows, and what to try next."
}

dn_main "$@"
