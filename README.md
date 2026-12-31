# do-nothing scripting template

A template for teaching scripting, development and electronics with lessons that do nothing until the learner says so.

Each lesson is a [do-nothing script](https://blog.danslimmon.com/2019/07/15/do-nothing-scripting-the-key-to-gradual-automation/): it explains every step, shows the exact command, and **runs nothing unless the learner chooses to**. They can run a step, type it themselves or skip it.

The script does nothing on its own, and that's the point. Learners see the whole procedure and the real code before any of it runs. Once a step makes sense, it can be automated, one step at a time.

```text
━━ Step 3: Count one colour [command]
   grep finds the lines that contain 'green', and -c counts them instead of
   printing them. You should see 4.

   $ grep -c green examples/01-scripting-traffic-log/lights.log

   [r] run  [m] type it myself  [s] skip  [h] help  [q] quit
```

It needs only bash, including the old version that comes with macOS. Python 3 is needed for the development and electronics lessons.

No computer to hand? You can read any lesson with `--dry-run` in GitHub Codespaces or on an iPad. To run for real there, a lesson has to be [written for it from the start](docs/ipad.md#write-a-lesson-that-runs-in-ish-or-a-codespace). [Working on an iPad](docs/ipad.md) covers the setup.

## Start a new project

1. Press **Use this template** on GitHub, then clone your new repository.
2. Run `./start-here.sh`. It's a do-nothing lesson that names your project and makes your first lesson.

## Add it to a project you already have

The whole tool is the `do-nothing/` folder. From your project:

```bash
git clone --depth 1 https://github.com/abuxton/do-nothing-scripting-template /tmp/do-nothing-template
/tmp/do-nothing-template/do-nothing/do-nothing install .
```

That adds `do-nothing/` and touches nothing else. To update it later, clone again and run the same command with `--update`. It only replaces a copy that's committed to git.

## Plan a course with the teach skill

One lesson teaches one thing. To turn a topic into a course, use Matt Pocock's [teach skill](https://www.aihero.dev/skills-teach) with your coding agent. It asks why you want to learn the topic, finds sources to cite, and picks each next lesson from what you already know. In this template, it writes those lessons as do-nothing scripts with a web page.

1. Get the skill: `npx skills@latest install`. It needs Node.js, and installs the version in [skills-lock.json](skills-lock.json). `./start-here.sh` offers to do this if you don't have the skill. In Claude Code you can use the plugin instead: `claude plugin install mattpocock-skills@claude-plugins-official`
2. Open your agent in the project's top folder and type `/teach`, then the topic and what you know already.
3. Do the lesson, tell the agent how it went, then type `/teach next lesson`.

Keep to one topic per project. [Build a course with the teach skill](do-nothing/AUTHORING.md#build-a-course-with-the-teach-skill) covers which file goes where. You can also write lessons without it.

## Ask a coding agent to do it

[llms.txt](llms.txt) tells an agent how to deploy the template and use it. For example:

```text
Read https://raw.githubusercontent.com/abuxton/do-nothing-scripting-template/main/llms.txt
and add the do-nothing tool to this repository. Then make a lesson about grep.
```

## Make lessons

```bash
./do-nothing/do-nothing new electronics lessons/02-blink "Blink an LED"     # from a starter kit
./do-nothing/do-nothing new --from steps.txt lessons/03-deploy "Deploy it"  # from a list of commands
./do-nothing/do-nothing check                                               # find what's missing or broken
```

| Kit | What you get |
|---|---|
| `scripting` | Try a command, put it in a script, change it |
| `development` | A small Python program and its tests; break it, watch the tests catch it, fix it |
| `electronics` | A Raspberry Pi Pico circuit: theory, [Wokwi and WireViz diagrams](do-nothing/AUTHORING.md#diagrams), wiring, test, turn off |
| `pico-setup` | A finished lesson that gets a Pico ready. Do it once per project |

You can add your own kits. [The authoring guide](do-nothing/AUTHORING.md) covers that and how to write a good lesson, for people and coding agents.

### Optional: lesson pages

Any lesson can also be a web page, with a quiz at the end and an `index.html` that links them all together. The pages are built from the lessons, so there's nothing to write twice.

```bash
./do-nothing/do-nothing new --page scripting lessons/03-next "The next lesson"   # a new lesson with a page
./do-nothing/do-nothing page lessons/02-blink                                    # a page for one you have
./do-nothing/do-nothing pages                                                    # build them again after a change
```

To see the examples' pages, open `index.html` from your copy in a browser. [Web pages](do-nothing/AUTHORING.md#web-pages) in the authoring guide covers the quiz, changing the look and putting them online.

## Examples

| Example | What it teaches |
|---|---|
| [Count things with a pipeline](examples/01-scripting-traffic-log/README.md) | Scripting: pipes, arguments, exit codes |
| [Test a traffic light](examples/02-development-traffic-light/README.md) | Development: functions and unit tests |
| [Build a traffic light](examples/03-electronics-traffic-light/README.md) | Electronics: LEDs, resistors, output pins |

Read one without running anything: `./examples/01-scripting-traffic-log/teach.sh --dry-run`

## Contributing

[CONTRIBUTING.md](CONTRIBUTING.md) covers getting set up and what to run before a pull request.

## Where it came from

The lesson engine and the shape of a lesson grew out of [pihut-advent](https://github.com/abuxton/pihut-advent), and the command-list idea out of the [do-nothing-scripting skill](https://github.com/abuxton/Skills/tree/main/skills/do-nothing-scripting). The lesson pages follow the ones in pihut-advent and [dojo](https://github.com/abuxton/dojo), which came from Matt Pocock's [teach skill](https://www.aihero.dev/skills-teach). Like both of those, this is [public domain](LICENSE).
