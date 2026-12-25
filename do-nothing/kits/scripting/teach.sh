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
  explain "The problem" \
"TODO: the job this script does, and why doing it by hand gets old."

  # ── Part 2: one command at a time ──────────────────────────────────
  cmd "Try the command on its own" \
"TODO: explain each part of the command, and say what you should see." \
"echo 'TODO: your command'"

  # ── Part 3: make it a script ───────────────────────────────────────
  cmd "Put it in a script" \
"TODO: say what the script adds to the command you just ran." \
"$(show_and_run "bash" 01_first.sh)"

  manual "Change something" \
"Open $LESSON/01_first.sh in your editor. TODO: a small change to make, and what it should do."

  cmd "Run it again" \
"TODO: what should be different this time." \
"bash $LESSON/01_first.sh"

  # ── Part 4: wrap up ────────────────────────────────────────────────
  explain "Recap" \
"TODO: what the learner now knows, and what to try next."
}

dn_main "$@"
