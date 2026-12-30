# Writing a do-nothing lesson

For people and coding agents. A lesson teaches a procedure by walking the learner through it. It explains every step, shows the exact command, and runs nothing unless the learner chooses to.

"Do-nothing" describes the script, not the learner. The learner does the work: they read, wire, type and run real code, and the script keeps the steps in order. A lesson can also grow. Write a step as `manual` first, then turn it into a `cmd` once you know the command that does it.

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

## Web pages

A lesson can also be a web page, in the style of the lessons that Matt Pocock's [teach skill](https://github.com/mattpocock/skills) makes. It shows one step at a time and ends with a short quiz. `index.html` at the top of the project links all the pages together. This needs Python 3.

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
- Ask about what the lesson taught. Make the wrong answers believable, and all the answers about the same length.
- "Read next" is one source: the best one, usually the official documentation.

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

- Write the lesson. Don't run its steps for the learner, and don't answer its prompts.
- Use `--dry-run` and `check` to test it, and run its scripts directly when they need no hardware.
- Never write that something was tested on hardware. Only the person holding it can say that.
- Keep to bash 3.2, which is what macOS has: no associative arrays, `mapfile` or `${var,,}`.

## Your own starter kits

Put a folder in `kits/KIND/` at the top of the project, with at least a `teach.sh`. If it has a `page.md`, `new --page` uses that. `{{TITLE}}` and `{{FOLDER}}` are filled in for each new lesson. A kit with the same name as a built-in one replaces it. Don't edit `do-nothing/` itself, because updating the tool replaces that folder.
