#!/usr/bin/env bash
# Tests for the do-nothing tool. Works on copies in a temporary folder.
set -u

TOOL="$(cd "$(dirname "$0")/.." && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "${WORK:?}"' EXIT
P="$WORK/project"
mkdir "$P" && cp -R "$TOOL" "$P/do-nothing"
cd "$P" || exit 1
TOOL_CMD="$P/do-nothing/do-nothing"
BAD=0

pass() { echo "ok    $1"; }
flunk() { echo "FAIL  $1"; BAD=$((BAD + 1)); }
works() { local n="$1"; shift; if "$BASH" "$@" >"$WORK/out" 2>&1 </dev/null; then pass "$n"; else flunk "$n"; cat "$WORK/out"; fi; }
refuses() { local n="$1"; shift; if "$BASH" "$@" >"$WORK/out" 2>&1 </dev/null; then flunk "$n"; else pass "$n"; fi; }
says() { if grep -qF -- "$2" "$WORK/out"; then pass "$1"; else flunk "$1 (wanted: $2)"; cat "$WORK/out"; fi; }
answer() { printf '%b' "$1" | "$BASH" "$2" ${3:+"$3"} ${4:+"$4"} >"$WORK/out" 2>&1; }

# Every kit makes a lesson that passes the check
for kit in $("$BASH" "$TOOL_CMD" kits); do
  works "new $kit" "$TOOL_CMD" new "$kit" "lessons/$kit" "Bob's & <my> lesson"
done
works "check passes on fresh lessons" "$TOOL_CMD" check
refuses "check --strict fails while TODOs are left" "$TOOL_CMD" check --strict
works "the development kit's own tests pass" -c 'python3 -B lessons/development/test_main.py'
works "lessons run from any folder" -c 'cd / && "$1" --list' _ "$P/lessons/scripting/teach.sh"
says "the title is kept as typed" "Bob's & <my> lesson"
if grep -rqF '{{' lessons; then flunk "no placeholders left"; else pass "no placeholders left"; fi

# Command lists
printf '# Say hi\necho "it'"'"'s $HOME"\n\n  12  git status\n' > steps.txt
works "new --from a command list" "$TOOL_CMD" new --from steps.txt lessons/deep/list "From a list"
works "its steps are listed" lessons/deep/list/teach.sh --list
says "a # line names the step" "Say hi"
answer 'r\nq\n' lessons/deep/list/teach.sh --from 2
says "quotes and variables survive" "it's $HOME"
answer '\ns\n' lessons/deep/list/teach.sh --from 3
says "history numbers are dropped" '$ git status'
printf '# nothing here\n' > empty.txt
refuses "an empty command list" "$TOOL_CMD" new --from empty.txt lessons/empty "Empty"

# Refusals
refuses "an existing folder" "$TOOL_CMD" new scripting lessons/scripting "Again"
refuses "a folder outside the project" "$TOOL_CMD" new scripting ../outside "Out"
refuses "a title that would run code" "$TOOL_CMD" new scripting lessons/bad 'Hi $(date)'
refuses "an unknown kit" "$TOOL_CMD" new nonsense lessons/x "X"

# The project's own kits
mkdir -p kits/mine && cp do-nothing/kits/scripting/* kits/mine/
works "a kit of your own" "$TOOL_CMD" new mine lessons/mine "Mine"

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
refuses "check finds a missing script" "$TOOL_CMD" check
says "and names it" "09_gone.sh"
rm -r lessons/engine
echo 'def broken(:' > lessons/development/main.py
refuses "check finds broken Python" "$TOOL_CMD" check

"$BASH" "$TOOL_CMD" new electronics lessons/wokwi "Wokwi" >/dev/null
rm -r lessons/development
works "check passes on the kit's Wokwi diagram" "$TOOL_CMD" check
D=lessons/wokwi/diagram.json
cp "$D" "$WORK/diagram"
sed 's/"r1:2"/"r9:2"/' "$WORK/diagram" > "$D"
refuses "check finds a wire to a missing part" "$TOOL_CMD" check
says "and names the wire" "r9:2"
sed 's/"id": "r1"/"id": "led1"/' "$WORK/diagram" > "$D"
refuses "check finds two parts with one name" "$TOOL_CMD" check
echo '{ "parts": [' > "$D"
refuses "check finds broken JSON" "$TOOL_CMD" check
echo '{}' > "$D"
refuses "check finds JSON that isn't a diagram" "$TOOL_CMD" check
says "and says what it needs" "not a Wokwi diagram"

# Lesson pages
rm -r lessons kits
if [ -e index.html ]; then flunk "no pages unless asked for"; else pass "no pages unless asked for"; fi
works "new --page" "$TOOL_CMD" new --page scripting lessons/02-two "Bob's & <my> lesson"
works "new --page keeps a kit's own page.md" "$TOOL_CMD" new --page pico-setup lessons/10-ten "Ten"
works "new without --page" "$TOOL_CMD" new scripting lessons/03-three "Three"
if [ -e lessons/03-three/page.md ]; then flunk "makes no page"; else pass "makes no page"; fi
works "a finished kit's page has no TODOs" -c '! grep -q TODO: lessons/10-ten/page.md lessons/10-ten/index.html'
works "check passes on fresh pages" "$TOOL_CMD" check
cp index.html "$WORK/out"
says "the index escapes titles" "Bob's &amp; &lt;my&gt; lesson"
works "the index is in number order" -c 'tr -d "\n" < index.html | grep -q "02-two.*10-ten" && ! grep -q 03-three index.html'
works "page, for a lesson you have" "$TOOL_CMD" page lessons/03-three/
works "it joins the index" -c 'grep -q lessons/03-three/index.html index.html'
refuses "page, where there's no lesson" "$TOOL_CMD" page lessons/nowhere

cat > lessons/03-three/teach.sh <<'EOF'
#!/usr/bin/env bash
LESSON="$(cd "$(dirname "$0")" && pwd)"
cd "$LESSON/../.." && . do-nothing/do-nothing.sh
dn_steps() {
  ask WHO "Who" "A name." "O'Brien & co"
  cmd "Greet (Ctrl+C to stop)" "Look:
- one
- two" "echo $(dn_q "$WHO")"
  guide "https://example.com/a?b=1&c=2" "Look here"
  cmd "Run it" "Go." "$(show_and_run "bash" 01_first.sh)"
}
dn_main "$@"
EOF
refuses "check finds a page that's out of date" "$TOOL_CMD" check
says "and says how to fix it" "do-nothing pages: lessons/03-three/index.html"
works "pages" "$TOOL_CMD" pages
works "pages --check" "$TOOL_CMD" pages --check
cp lessons/03-three/index.html "$WORK/out"
says "an answer is quoted in later commands" "echo 'O'\\''Brien &amp; co'"
says "a list is a list" "<ul><li>one</li><li>two</li></ul>"
says "a guide is a link" 'href="https://example.com/a?b=1&amp;c=2"'
says "a script is shown, then run on its own" "<pre>bash lessons/03-three/01_first.sh</pre>"
echo ':root { --accent: teal; }' > theme.css
works "pages, with a theme" "$TOOL_CMD" pages
works "every page loads it" -c 'grep -q ../../theme.css lessons/02-two/index.html'
sed 's/- \[x\]/- [ ]/' lessons/03-three/page.md > "$WORK/t" && cp lessons/03-three/page.md "$WORK/page" && cp "$WORK/t" lessons/03-three/page.md
refuses "a question with no right answer" "$TOOL_CMD" pages
says "and names it" "lessons/03-three: page.md: question 1"
cp "$WORK/page" lessons/03-three/page.md
echo mine > lessons/03-three/index.html
refuses "a page someone else made isn't replaced" "$TOOL_CMD" pages
works "it's still there" -c 'grep -qx mine lessons/03-three/index.html'
rm lessons/*/page.md
works "taking every page away" "$TOOL_CMD" pages
if [ -e index.html ] || [ -e lessons/02-two/index.html ]; then flunk "removes the built ones"; else pass "removes the built ones"; fi
works "and leaves the rest" -c 'grep -qx mine lessons/03-three/index.html'

# Looking for the teach skill
REAL_HOME="$HOME"; export HOME="$WORK/home"; mkdir "$HOME"
works "skill, when it's missing" "$TOOL_CMD" skill
says "says how to get it" "npx skills@latest add mattpocock/skills --skill=teach"
echo '{ "skills": { "teach": {} } }' > skills-lock.json
works "skill, with a lock file" "$TOOL_CMD" skill
says "uses the locked version" "npx skills@latest install"
mkdir -p .claude/skills/teach && touch .claude/skills/teach/SKILL.md
works "skill, in the project" "$TOOL_CMD" skill
says "finds it" "is installed: $P/.claude/skills/teach"
rm -r .claude
mkdir -p "$HOME/.claude/plugins/cache/x/mattpocock-skills/1/skills/productivity/teach"
touch "$HOME/.claude/plugins/cache/x/mattpocock-skills/1/skills/productivity/teach/SKILL.md"
works "skill, as a plugin" "$TOOL_CMD" skill
says "finds that too" "The teach skill is installed"
rm -r "$HOME/.claude"

# Installing in another project
O="$WORK/other"; mkdir "$O"; git -C "$O" init -q; echo keep > "$O/README.md"
g() { git -C "$O" -c user.name=t -c user.email=t@example.com "$@"; }
works "install" "$TOOL_CMD" install "$O"
says "it suggests the teach skill" "The teach skill isn't installed"
export HOME="$REAL_HOME"
if [ "$(git -C "$O" ls-files -o --exclude-standard | grep -v '^do-nothing/')" = "README.md" ]; then pass "it adds only do-nothing/"; else flunk "it adds only do-nothing/"; fi
works "the installed copy works" "$O/do-nothing/do-nothing" new pico-setup lessons/00-pico-setup "Set up"
works "and checks" "$O/do-nothing/do-nothing" check --strict
refuses "installing twice" "$TOOL_CMD" install "$O"
refuses "--update before it's committed" "$TOOL_CMD" install "$O" --update
g add -A; g commit -qm one
echo '# mine' >> "$O/do-nothing/VERSION"
refuses "--update over uncommitted changes" "$TOOL_CMD" install "$O" --update
g commit -qam two
works "--update" "$TOOL_CMD" install "$O" --update
if cmp -s "$TOOL/VERSION" "$O/do-nothing/VERSION"; then pass "it brings the new version"; else flunk "it brings the new version"; fi

echo
if [ "$BAD" -eq 0 ]; then echo "All passed"; else echo "$BAD failed"; exit 1; fi
