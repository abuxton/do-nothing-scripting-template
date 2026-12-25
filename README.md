# no-code scripting template

A template for teaching scripting, development and electronics without asking anyone to write code first.

Each lesson is a [do-nothing script](https://blog.danslimmon.com/2019/07/15/do-nothing-scripting-the-key-to-gradual-automation/): it explains every step, shows the exact command, and **runs nothing unless the learner chooses to**. They can run a step, type it themselves or skip it.

```text
━━ Step 3: Count one colour [command]
   grep finds the lines that contain 'green', and -c counts them instead of
   printing them. You should see 4.

   $ grep -c green examples/01-scripting-traffic-log/lights.log

   [r] run  [m] type it myself  [s] skip  [h] help  [q] quit
```

It needs only bash, including the old version that comes with macOS. Python 3 is needed for the development and electronics lessons.

## Start a new project

1. Press **Use this template** on GitHub, then clone your new repository.
2. Run `./start-here.sh`. It's a do-nothing lesson that names your project and makes your first lesson.

## Add it to a project you already have

The whole tool is the `no-code/` folder. From your project:

```bash
git clone --depth 1 https://github.com/abuxton/no-code-scripting-template /tmp/no-code-template
/tmp/no-code-template/no-code/no-code install .
```

That adds `no-code/` and touches nothing else. To update it later, clone again and run the same command with `--update`. It only replaces a copy that's committed to git.

## Ask a coding agent to do it

[llms.txt](llms.txt) tells an agent how to deploy the template and use it. For example:

```text
Read https://raw.githubusercontent.com/abuxton/no-code-scripting-template/main/llms.txt
and add the no-code tool to this repository. Then make a lesson about grep.
```

## Make lessons

```bash
./no-code/no-code new electronics lessons/02-blink "Blink an LED"     # from a starter kit
./no-code/no-code new --from steps.txt lessons/03-deploy "Deploy it"  # from a list of commands
./no-code/no-code check                                               # find what's missing or broken
```

| Kit | What you get |
|---|---|
| `scripting` | Try a command, put it in a script, change it |
| `development` | A small Python program and its tests; break it, watch the tests catch it, fix it |
| `electronics` | A Raspberry Pi Pico circuit: theory, wiring, test, turn off |
| `pico-setup` | A finished lesson that gets a Pico ready. Do it once per project |

You can add your own kits. [The authoring guide](no-code/AUTHORING.md) covers that and how to write a good lesson, for people and coding agents.

## Examples

| Example | What it teaches |
|---|---|
| [Count things with a pipeline](examples/01-scripting-traffic-log/README.md) | Scripting: pipes, arguments, exit codes |
| [Test a traffic light](examples/02-development-traffic-light/README.md) | Development: functions and unit tests |
| [Build a traffic light](examples/03-electronics-traffic-light/README.md) | Electronics: LEDs, resistors, output pins |

Read one without running anything: `./examples/01-scripting-traffic-log/teach.sh --dry-run`

## Where it came from

The lesson engine and the shape of a lesson grew out of [pihut-advent](https://github.com/abuxton/pihut-advent), and the command-list idea out of the [do-nothing-scripting skill](https://github.com/abuxton/Skills/tree/main/skills/do-nothing-scripting). Like both of those, this is [public domain](LICENSE).
