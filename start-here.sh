#!/usr/bin/env bash
# Start here: turn a fresh copy of the template into your own project.
# It's a do-nothing lesson itself, so nothing changes unless you press [r].
cd "$(dirname "$0")" || exit 1
. do-nothing/do-nothing.sh || exit 1

DN_TITLE="Start here – make this template yours"
DN_DESC="A short tour of how these lessons work. You will:
- name your project
- make a first lesson from a starter kit
- check it
- clear out what you don't need"
DN_DONE="✔ Your project is ready."
TEACH="$(./do-nothing/do-nothing skill)"   # only looks
KINDS="$(./do-nothing/do-nothing kits | sed 's/^/- /')"

dn_steps() {
  explain "How this works" \
"This is a do-nothing script: on its own, it does nothing. Each step explains itself and shows its exact command, and you decide what happens:
- r runs the command
- m means you type it yourself
- s skips it
Your lessons will work the same way."

  cmd "See the examples" \
"There are three worked examples:
- scripting
- development
- electronics
Read any of them without running it by adding --dry-run." \
"./do-nothing/do-nothing list"

  ask PROJECT "Name your project" \
"A short title for the top of the README. Leave out:
- double quotes
- dollar signs
- backticks
- backslashes" "My lessons"

  cmd "Write your README" \
"This replaces the template's README.md with a short one about your project. Git still has the old one." \
"./do-nothing/do-nothing readme $(dn_q "$PROJECT") --force"

  ask KIND "Pick a starter kit" \
"The kinds are:
$KINDS
For electronics, choose pico-setup first if your project has no Pico set up yet." "scripting"

  ask TOPIC "Name your first lesson" \
"What will it teach? For example: Blink an LED." "My first lesson"

  cmd "Make the lesson" \
"This copies the starter kit into lessons/01-first/, with your title filled in." \
"./do-nothing/do-nothing new $(dn_q "$KIND") lessons/01-first $(dn_q "$TOPIC")"

  cmd "Read it through" \
"The steps are there already. The TODOs are the parts only you can write." \
"./lessons/01-first/teach.sh --dry-run"

  cmd "Check it" \
"This looks for missing files and broken scripts in every lesson, and counts your TODOs. It never runs a lesson's commands. GitHub runs it too, each time you push." \
"./do-nothing/do-nothing check"

  cmd "Give it a web page (optional)" \
"A lesson can also be a page to read in a browser, one step at a time, with a short quiz at the end. index.html at the top of the project links all your pages together. You can add a page to any lesson later." \
"./do-nothing/do-nothing page lessons/01-first"

  cmd "Remove the examples (optional)" \
"Skip this to keep them for reference. They're always in the template's own repository too. The second command takes them off the index page." \
"git rm -rq examples && ./do-nothing/do-nothing pages"

  case "$TEACH" in
    *"isn't installed"*)
      cmd "Get the teach skill (optional)" \
"I looked for Matt Pocock's teach skill and didn't find it. With it, your coding agent can plan a whole course on a topic, and write each part as a lesson like these:
- This installs the version named in skills-lock.json, inside this project.
- It needs Node.js.
- Git ignores the installed files, so each person who clones runs this.
In Claude Code you can skip this and get all of Matt's skills as a plugin:
claude plugin install mattpocock-skills@claude-plugins-official" \
"npx skills@latest install" ;;
    *)
      explain "You have the teach skill" "$TEACH" ;;
  esac

  cmd "Save it in git" \
"This also removes start-here.sh, because its job is done. git status shows you exactly what's going in." \
"git rm -q start-here.sh && git add -A README.md lessons index.html && git status --short && git commit -m 'Start the project from the do-nothing template'"

  explain "What next" \
"Open lessons/01-first/teach.sh and replace the TODOs, or ask a coding agent to: AGENTS.md points it at the authoring guide. Then run the lesson yourself, start to finish.
To grow it into a course, use Matt Pocock's teach skill:
1. Open your coding agent in this folder.
2. Type /teach, then your topic and what you know already.
Your README and do-nothing/AUTHORING.md say more."
}

dn_main "$@"
