#!/usr/bin/env bash
# Tests for the no-code tool. Works on copies in a temporary folder.
set -u

TOOL="$(cd "$(dirname "$0")/.." && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "${WORK:?}"' EXIT
P="$WORK/project"
mkdir "$P" && cp -R "$TOOL" "$P/no-code"
cd "$P" || exit 1
NC="$P/no-code/no-code"
BAD=0

pass() { echo "ok    $1"; }
flunk() { echo "FAIL  $1"; BAD=$((BAD + 1)); }
works() { local n="$1"; shift; if "$BASH" "$@" >"$WORK/out" 2>&1 </dev/null; then pass "$n"; else flunk "$n"; cat "$WORK/out"; fi; }
refuses() { local n="$1"; shift; if "$BASH" "$@" >"$WORK/out" 2>&1 </dev/null; then flunk "$n"; else pass "$n"; fi; }
says() { if grep -qF -- "$2" "$WORK/out"; then pass "$1"; else flunk "$1 (wanted: $2)"; cat "$WORK/out"; fi; }
answer() { printf '%b' "$1" | "$BASH" "$2" ${3:+"$3"} ${4:+"$4"} >"$WORK/out" 2>&1; }

# Every kit makes a lesson that passes the check
for kit in $("$BASH" "$NC" kits); do
  works "new $kit" "$NC" new "$kit" "lessons/$kit" "Bob's & <my> lesson"
done
works "check passes on fresh lessons" "$NC" check
refuses "check --strict fails while TODOs are left" "$NC" check --strict
works "the development kit's own tests pass" -c 'python3 -B lessons/development/test_main.py'
works "lessons run from any folder" -c 'cd / && "$1" --list' _ "$P/lessons/scripting/teach.sh"
says "the title is kept as typed" "Bob's & <my> lesson"
if grep -rqF '{{' lessons; then flunk "no placeholders left"; else pass "no placeholders left"; fi

# Command lists
printf '# Say hi\necho "it'"'"'s $HOME"\n\n  12  git status\n' > steps.txt
works "new --from a command list" "$NC" new --from steps.txt lessons/deep/list "From a list"
works "its steps are listed" lessons/deep/list/teach.sh --list
says "a # line names the step" "Say hi"
answer 'r\nq\n' lessons/deep/list/teach.sh --from 2
says "quotes and variables survive" "it's $HOME"
answer '\ns\n' lessons/deep/list/teach.sh --from 3
says "history numbers are dropped" '$ git status'
printf '# nothing here\n' > empty.txt
refuses "an empty command list" "$NC" new --from empty.txt lessons/empty "Empty"

# Refusals
refuses "an existing folder" "$NC" new scripting lessons/scripting "Again"
refuses "a folder outside the project" "$NC" new scripting ../outside "Out"
refuses "a title that would run code" "$NC" new scripting lessons/bad 'Hi $(date)'
refuses "an unknown kit" "$NC" new nonsense lessons/x "X"

# The project's own kits
mkdir -p kits/mine && cp no-code/kits/scripting/* kits/mine/
works "a kit of your own" "$NC" new mine lessons/mine "Mine"

# The engine
mkdir -p lessons/engine && cp lessons/scripting/README.md lessons/engine/
sed '/^dn_steps() {/,$d' lessons/scripting/teach.sh > lessons/engine/teach.sh
cat >> lessons/engine/teach.sh <<'EOF'
dn_steps() {
  explain "One" "First."
  ask NAME "Name" "Who?" "Ada"
  cmd "Greet" "Says hello." "echo Hello $(dn_q "$NAME")"
  cmd "Interrupt" "Stops itself." "kill -INT \$\$"
  cmd "Fail" "Goes wrong." "exit 3"
  explain "Last" "The end."
}
dn_main "$@"
EOF
chmod +x lessons/engine/teach.sh
L=lessons/engine/teach.sh
works "--dry-run needs no answers" "$L" --dry-run
says "--dry-run uses the default answer" 'echo Hello Ada'
answer "\nO'Brien; echo oops\nr\nr\nr\n\n\n" "$L"
says "an answer can't run as code" "Hello O'Brien; echo oops"
says "Ctrl+C stops the command, not the lesson" "stopped with Ctrl+C"
says "a failing command is reported" "exited with 3"
says "the lesson finishes" "All steps finished"
answer 'Bob\nr\nq\n' "$L" --from 3
says "--from still asks for values" "Hello Bob"
refuses "--from past the end" "$L" --from 99

# What check catches
sed 's/exit 3/bash $LESSON\/09_gone.sh/' "$L" > "$WORK/t" && cat "$WORK/t" > "$L"
refuses "check finds a missing script" "$NC" check
says "and names it" "09_gone.sh"
rm -r lessons/engine
echo 'def broken(:' > lessons/development/main.py
refuses "check finds broken Python" "$NC" check

# Installing in another project
O="$WORK/other"; mkdir "$O"; git -C "$O" init -q; echo keep > "$O/README.md"
g() { git -C "$O" -c user.name=t -c user.email=t@example.com "$@"; }
works "install" "$NC" install "$O"
if [ "$(git -C "$O" ls-files -o --exclude-standard | grep -v '^no-code/')" = "README.md" ]; then pass "it adds only no-code/"; else flunk "it adds only no-code/"; fi
works "the installed copy works" "$O/no-code/no-code" new pico-setup lessons/00-pico-setup "Set up"
works "and checks" "$O/no-code/no-code" check --strict
refuses "installing twice" "$NC" install "$O"
refuses "--update before it's committed" "$NC" install "$O" --update
g add -A; g commit -qm one
echo '# mine' >> "$O/no-code/VERSION"
refuses "--update over uncommitted changes" "$NC" install "$O" --update
g commit -qam two
works "--update" "$NC" install "$O" --update
if cmp -s "$TOOL/VERSION" "$O/no-code/VERSION"; then pass "it brings the new version"; else flunk "it brings the new version"; fi

echo
if [ "$BAD" -eq 0 ]; then echo "All passed"; else echo "$BAD failed"; exit 1; fi
