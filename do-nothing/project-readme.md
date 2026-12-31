# {{TITLE}}

TODO: who these lessons are for, and what they'll be able to do afterwards.

## Lessons

| Lesson | Topic | You need |
|---|---|---|
| [1](lessons/01-first/README.md) | TODO: topic | TODO: parts or tools |

## How to follow along

Each lesson's folder has a `README.md`, the lesson's code and a `teach.sh`. The lesson is a [do-nothing script](https://blog.danslimmon.com/2019/07/15/do-nothing-scripting-the-key-to-gradual-automation/): every step explains itself and shows the exact command, and **nothing runs unless you choose it**.

```bash
./lessons/01-first/teach.sh --help       # what the lesson covers, modes, keys
./lessons/01-first/teach.sh --list       # the steps, in order
./lessons/01-first/teach.sh --dry-run    # read it all, run nothing
./lessons/01-first/teach.sh              # step by step: [r]un / [m]anual / [s]kip / [q]uit
./lessons/01-first/teach.sh --from 5     # resume at step 5
```

## Learning with an agent

These lessons can grow into a course with Matt Pocock's [teach skill](https://www.aihero.dev/skills-teach). Run `./do-nothing/do-nothing skill` to see whether you have it. Then open your coding agent in this folder and type `/teach`, then the topic and what you know already. [The authoring guide](do-nothing/AUTHORING.md#build-a-course-with-the-teach-skill) covers what it adds here.

## Adding a lesson

```bash
./do-nothing/do-nothing new scripting lessons/02-next "The next lesson"
./do-nothing/do-nothing check
```

Want a web page for a lesson too? `./do-nothing/do-nothing page lessons/02-next` adds one, and `./do-nothing/do-nothing pages` builds them again after a change.

`./do-nothing/do-nothing help` lists everything else. [The authoring guide](do-nothing/AUTHORING.md) covers how to write a good one.
