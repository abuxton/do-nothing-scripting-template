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
  explain "What this does" \
"TODO: say what these commands achieve together, and when you'd use them."

  # {{STEPS}}
  explain "Recap" \
"TODO: what the learner did, and what to try next."
}

dn_main "$@"
