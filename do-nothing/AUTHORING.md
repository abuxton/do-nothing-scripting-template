# Writing a do-nothing lesson

For people and coding agents. A lesson teaches a procedure by walking the learner through it. It explains every step, shows the exact command, and runs nothing unless the learner chooses to.

"Do-nothing" describes the script, not the learner. The learner does the work: they read, wire, type and run real code, and the script keeps the steps in order. A lesson can also grow. Write a step as `manual` first, then turn it into a `cmd` once you know the command that does it.

**Teaching a whole topic, or learning one?** Use Matt Pocock's [teach skill](https://www.aihero.dev/skills-teach) to decide what each lesson should cover, and this guide to build it. See [Build a course with the teach skill](#build-a-course-with-the-teach-skill).

## Make one

1. Start from a kit: `./do-nothing/do-nothing new KIND lessons/NN-name "Title"`. `./do-nothing/do-nothing kits` lists the kinds.
2. Already know the commands? Put them in a text file, one per line, with a `# title` line above each. Then run `./do-nothing/do-nothing new --from steps.txt lessons/NN-name "Title"`. To get that list from shell history or an asciinema recording, use the [do-nothing-scripting skill](https://github.com/abuxton/Skills/tree/main/skills/do-nothing-scripting).
3. Replace every `TODO:` in `teach.sh`, the code and `README.md`.
4. Run `./do-nothing/do-nothing check`, then read it as the learner will: `./lessons/NN-name/teach.sh --dry-run`.
5. Do the whole lesson yourself, start to finish.
6. Add it to the table in the project's `README.md`.
7. Optional: give it a [web page](#web-pages).

## Steps

| Step | Use it for |
|---|---|
| `explain "Title" "Text"` | One idea the learner needs before the next step |
| `manual "Title" "Instructions"` | Something done by hand: wiring, clicking, editing a file |
| `cmd "Title" "Why" "command"` | A command to run, skip or type |
| `ask VAR "Title" "Text" "default"` | A value that later steps use as `$VAR` |
| `guide "URL"` | Opening a web page with pictures or diagrams |

Inside a command:

- `$LESSON` is the lesson's folder. Commands run from the project's top folder.
- `$(show_and_run "python3" main.py)` prints a lesson file, then runs it.
- `$(dn_q "$VAR")` quotes an `ask` answer. Always use it, because learners type spaces and apostrophes.

Text is in double quotes, so write `\"`, `\$` and `` \` `` for those characters.

## What makes a good lesson

- **Go in this order:** the idea, one small thing that works, the full version, what to do if it fails, a recap.
- **One new idea per step.** If the explanation needs "and also", split the step.
- **Show lists as lists.** Put three or more items one per line, never in a sentence: parts, options, keys, checks, faults. See [Lists](#lists).
- **Say what they should see.** "You should see OK" lets a learner know it worked. Say so when a step is meant to fail.
- **Test the parts before the whole.** Check the wiring or the data before running the program that needs it.
- **Say how to stop.** Put "(Ctrl+C to stop)" in the title of anything that loops forever.
- **Number the scripts** `01_`, `02_` in the order they're used. `check` makes sure each one a step mentions exists.
- **Explain anything that installs, deletes or overwrites** before the command, and keep it inside the project folder.
- **Leave things tidy.** End with outputs off and leftovers cleaned up, and say what to keep for next time.
- **Link guides, don't copy them.** Write from their structure in your own words, and say which steps are extras.

## Lists

A list down the page is easier to spot and read than one inside a sentence. Start each item on its own line in the step's text:

```bash
  explain "What you need" \
"Get these ready:
- a breadboard
- a USB cable
- three 330 ohm resistors"
```

- Use `- ` for items in any order, and `1. ` for steps, sequences and faults to try in turn.
- Put a short line before the list that says what it is.
- Keep each item under 76 characters. Longer ones wrap, and the second line isn't indented.
- Do the same in `DN_DESC` and in the lesson's `README.md`, including "You need".

## Diagrams

An electronics lesson has two diagrams. Both are text files, so git shows what changed.

| File | Tool | Use it to |
|---|---|---|
| `diagram.json` | [Wokwi](https://wokwi.com) | Show what the parts look like, and run the circuit in a browser before building it |
| `wiring.yaml` | [WireViz](https://github.com/wireviz/WireViz) | Draw `wiring.svg`, a chart of which pin goes to which, for the README |

They must match each other, the steps in `teach.sh` and the comments in the scripts. `check` finds a broken `diagram.json`, but it can't tell whether the wiring is right.

**Wokwi**

1. Open a [new Pico project](https://wokwi.com/projects/new/micropython-pi-pico) and paste in the lesson's `diagram.json` and a script as `main.py`.
2. Move and wire the parts there, and press play to test it.
3. Copy the finished `diagram.json` back into the lesson.

- Pins are written `part:pin`, such as `pico:GP15`. The Pico's grounds are `GND.1` to `GND.8`, counted in physical pin order, so pin 18 is `GND.4`. The [format guide](https://docs.wokwi.com/diagram-format) has the rest.
- Keep the Pico's `env` setting. It tells Wokwi to run MicroPython.
- Start each script with `time.sleep(0.1)`, before it sets up any pins. Without it, GP15 can stay off in Wokwi while USB starts.
- To save learners the pasting, save the project on Wokwi and use its link in the lesson's `guide` step. Projects on Wokwi's free plan are public.
- A circuit that works in Wokwi hasn't been tested on hardware. Say "works in Wokwi" if you ran it there.

**WireViz**

It needs [Graphviz](https://graphviz.org/download/): `brew install graphviz` on macOS, or `sudo apt install graphviz` on Debian and Ubuntu. Only the author needs these tools, because `wiring.svg` is saved with the lesson.

```bash
python3 -m venv .venv      # skip this if .venv/ is already there
.venv/bin/python -m pip install wireviz==0.4.1
.venv/bin/wireviz -f s lessons/NN-name/wiring.yaml
```

Show it in the lesson's `README.md` with `![Wiring diagram](wiring.svg)`. Redraw it whenever `wiring.yaml` changes.

## Build a course with the teach skill

[teach](https://www.aihero.dev/skills-teach) is an agent skill by Matt Pocock ([source](https://github.com/mattpocock/skills/tree/main/skills/productivity/teach)). It turns a folder into a course on one topic, taught over many sessions. It asks why the learner wants the topic, finds sources it can cite, then picks each next lesson from what they've shown they know.

The two fit together: **teach decides what to teach, and do-nothing lessons are how it's taught.** You can write lessons without the skill, but use it when they should add up to something.

### Get it and start it

`./do-nothing/do-nothing skill` tells you whether you have it. If not, pick one:

```bash
npx skills@latest install                                             # in a project made from the template
claude plugin install mattpocock-skills@claude-plugins-official       # Claude Code: all of Matt's skills, updates itself
npx skills@latest add mattpocock/skills --skill=teach                 # any agent: only teach, copied into this project
```

The first one reads `skills-lock.json`, which names the exact version, so everyone on the project gets the same one. Run it again after cloning, because git ignores the installed files. To move to the newest version, run `npx skills@latest update teach` and commit `skills-lock.json`. Installing both the plugin and a copy gives you the skill twice.

Then open your agent in the project's top folder and type the command yourself. An agent can't start this skill on its own.

```text
/teach Pico electronics. I know some Python, but I've never built a circuit.
```

Say what the learner already knows, because the skill doesn't test for it. For each lesson after that, open a new session and type `/teach next lesson`. If your agent can't find `/teach` after installing the plugin, type `/mattpocock-skills:teach`.

### What goes where

| teach's file | In this project |
|---|---|
| `MISSION.md` | The same, at the top of the project: why this topic, and what success looks like |
| `RESOURCES.md` | The same: the sources that lessons cite, and communities to ask |
| `NOTES.md` | The same: how the learner likes to be taught |
| `learning-records/` | The same: what the learner has shown they know |
| `reference/*.html` | The same: cheat sheets and glossaries. Link `../do-nothing/pages/style.css` and use `<body class="reference">` |
| `lessons/0001-name.html` | **Different:** a folder, `lessons/01-name/`, made with `new --page`. Its `index.html` is built |
| `assets/` | **Different:** the stylesheet and quiz are in `do-nothing/pages/`. Restyle with `theme.css`. Use `assets/` only for something new that several lessons share |

### For the agent running teach

Follow the skill. Where it says how to save a lesson, do this instead:

1. Read `MISSION.md`, `NOTES.md`, `RESOURCES.md`, `learning-records/` and the last lesson. If there's no mission, ask the person for it before you write a lesson.
2. Make the lesson with the next number: `./do-nothing/do-nothing new --page KIND lessons/NN-name "Title"`.
3. Put what the learner does in `teach.sh`, and the win, the quiz and the one best source in `page.md`. Add a line that starts `**Mission link:**` near the top of the lesson's `README.md`, saying how the lesson moves the mission forward.
4. From the second lesson on, open with an `explain` step that asks them to recall something from an earlier lesson.
5. Cite a source for each fact, and only sources you opened in this session. A full web address in a step becomes a link on the page. `page.md` and `README.md` take Markdown links.
6. Add new commands and terms to a sheet in `reference/`, and link it from `page.md`: `[cheat sheet](../../reference/name.html)`.
7. Run `pages`, then `check --strict`. Open `lessons/NN-name/index.html` for the person, and tell them how to run its `teach.sh`.
8. Write a learning record when they show they've understood something, not when the lesson is finished.

### Before you rely on it

- **One topic per project.** The skill keeps its files at the top of the folder. To learn something while working on an app, use a separate repository made from this template.
- **Check what it writes.** Its author says it isn't reliable enough to trust unchecked. Read the sources it cites, and do the lesson yourself.

## Web pages

A lesson can also be a web page, in the style of the lessons that the [teach skill](#build-a-course-with-the-teach-skill) makes. It shows one step at a time and ends with a short quiz. `index.html` at the top of the project links all the pages together. This needs Python 3.

```bash
./do-nothing/do-nothing new --page scripting lessons/02-next "The next lesson"   # a new lesson with a page
./do-nothing/do-nothing page lessons/01-first                                    # a page for a lesson you have
./do-nothing/do-nothing pages                                                    # build them all again
```

**Don't edit an `index.html` by hand.** Change what it's made from, then run `pages`. `check` tells you when a page is out of date.

| On the page | Comes from |
|---|---|
| Title, summary, what you need | The top of the lesson's `README.md` |
| Steps and commands | `teach.sh` |
| Wiring, and what to do if it goes wrong | Those sections of `README.md` |
| Your win, the quiz, what to read next | `page.md` |
| The index's title and summary | The top of the project's `README.md` |

In `page.md`:

- Each `##` heading becomes a step after the lesson's own. Add or remove any you like.
- "Check yourself" is the quiz. Start each question with `###`, mark one answer `- [x]` and the others `- [ ]`, and explain the right one on a `Why:` line.
- Ask about what the lesson taught. Make the wrong answers believable. Give every answer in a question the same number of words, and move the right one around, so that nothing gives it away.
- "Read next" is one source: the best one, usually the official documentation. Open it first, to check it says what you think.

**No page for a lesson any more?** Delete its `page.md` and run `pages`.

**Change the look:** put a `theme.css` at the top of the project and run `pages`. Every page loads it last. The colours are the variables at the top of [`pages/style.css`](pages/style.css).

**Put them online:** in the repository's settings on GitHub, under Pages, choose **Deploy from a branch**, then your main branch and `/ (root)`. Add an empty file called `.nojekyll` at the top of the project first, so that GitHub serves the files as they are. The template already has one.

The pages run nothing: there's no simulator. An electronics lesson can link to [Wokwi](#diagrams) in a `guide` step instead.

## Electronics

- "Unplug the Pico" comes before every wiring step. Plugging back in comes only after a "check before you power up" step.
- Give the GPIO name and the physical pin number every time: `GP15 (pin 20)`.
- Give every part's value, and say which way round it goes if that matters.
- Repeat the wiring in a comment at the top of each script.
- Check pins, voltages and currents against the datasheet or [pico.pinout.xyz](https://pico.pinout.xyz). Don't rely on memory.
- Keep the README's "Tested on hardware" line true. `check` can't test a circuit.

## For coding agents

- Only the person can start the teach skill. When they ask to learn a topic or want a course, suggest they type `/teach`, and tell them how to get it if it's missing. Don't install it without asking, and don't copy its workflow by hand.
- Asked for one lesson and no course? Write it with this guide. You don't need the skill.
- Write the lesson. Don't run its steps for the learner, and don't answer its prompts.
- Use `--dry-run` and `check` to test it, and run its scripts directly when they need no hardware.
- Never write that something was tested on hardware. Only the person holding it can say that.
- Keep to bash 3.2, which is what macOS has: no associative arrays, `mapfile` or `${var,,}`.

## Your own starter kits

Put a folder in `kits/KIND/` at the top of the project, with at least a `teach.sh`. If it has a `page.md`, `new --page` uses that. `{{TITLE}}` and `{{FOLDER}}` are filled in for each new lesson. A kit with the same name as a built-in one replaces it. Don't edit `do-nothing/` itself, because updating the tool replaces that folder.
