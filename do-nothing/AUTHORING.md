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

Put a folder in `kits/KIND/` at the top of the project, with at least a `teach.sh`. `{{TITLE}}` and `{{FOLDER}}` are filled in for each new lesson. A kit with the same name as a built-in one replaces it. Don't edit `do-nothing/` itself, because updating the tool replaces that folder.
