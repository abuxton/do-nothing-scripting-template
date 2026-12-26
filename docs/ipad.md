# Working on an iPad

There are two ways to work on do-nothing lessons on an iPad. **In iSH you can read any lesson with `--dry-run`.** Running its steps for real is different: a lesson only works there if it was [written for the iPad from the start](#write-a-lesson-that-runs-on-an-ipad). To run any other lesson, use Codespaces.

| | Good for | Needs |
|---|---|---|
| [iSH](https://ish.app) | Dry runs, reading guides, small edits, and lessons written for the iPad | Nothing once it's set up, except to push and pull |
| [GitHub Codespaces](#use-codespaces-to-run-lessons) | Running lessons and tests, a full editor | Internet and a GitHub account |

A keyboard helps with both.

## Set up iSH

iSH is a small Linux that runs on the iPad. It's Alpine Linux, so you install packages with `apk add`. There's no `apt`.

1. Install [iSH Shell](https://apps.apple.com/app/ish-shell/id1436902243) from the App Store and open it.
2. Install the basics, and a few things that make it nicer to work in:

   ```sh
   apk update
   apk add bash git python3 openssh-client nano less tmux
   ```

   | Package | Why |
   |---|---|
   | `bash` | The lessons are bash scripts. iSH starts with only `sh` |
   | `git` | Get your project and save your work |
   | `python3` | Development lessons |
   | `openssh-client` | Push to GitHub with a key, or connect to another computer |
   | `nano` | A simple editor |
   | `less` | Read a long `--dry-run` a page at a time, in colour |
   | `tmux` | A second terminal, for steps you type yourself |

3. Start bash. Do this each time you open iSH:

   ```sh
   bash
   ```

4. Clone a project and read a lesson. This one is the template itself:

   ```bash
   git clone https://github.com/abuxton/do-nothing-scripting-template
   cd do-nothing-scripting-template
   ./examples/01-scripting-traffic-log/teach.sh --dry-run | less -R
   ```

   `--dry-run` shows the whole lesson and runs nothing. Press `q` to leave `less`. To run the steps for real, check that the lesson says it works on an iPad, or use a codespace.

## Save your work to GitHub

GitHub doesn't accept your account password from git, so use a key.

1. Tell git who you are:

   ```bash
   git config --global user.name "Your name"
   git config --global user.email "you@example.com"
   ```

2. Make a key, and set a passphrase when it asks:

   ```bash
   ssh-keygen -t ed25519
   cat ~/.ssh/id_ed25519.pub
   ```

3. Copy the line it prints into [GitHub's SSH keys page](https://github.com/settings/keys). It's the `.pub` file you share, never the other one.
4. Clone your own project with its SSH address: `git clone git@github.com:YOU/YOUR-PROJECT.git`

Push often. Deleting the iSH app deletes everything in it. To back up all of iSH, go to its **Settings**, then **Filesystems**, choose the one mounted at `/`, and tap **Export**.

## Tips for iSH

- **Two terminals:** run `tmux`, then press Ctrl+B and `c` for another window, and Ctrl+B and `n` to switch. Use the second one when you choose `m` to type a step yourself.
- **Edit in another app:** in the Files app, tap **Edit** in the sidebar and turn on iSH. Your files then show up there for other apps.
- **"not found" when a script runs:** it needs a tool you don't have. `apk search NAME` shows whether Alpine has it. If it doesn't, use a codespace.
- **It's slow, Python most of all.** Give a command time before you stop it.
- **iPadOS pauses iSH when you switch away.** Stay in the app while something runs. If a lesson stops, carry on with `--from N`.
- **Web pages don't open from a step.** Copy the address into Safari instead.
- **`apk update` says "temporary error":** connect to Wi-Fi, then close and reopen iSH.
- **"symbol not found" after installing something:** run `apk upgrade -a`.

The [iSH wiki](https://github.com/ish-app/ish/wiki) has more.

## Write a lesson that runs on an iPad

Make the iPad the first decision, not something to fix at the end. Most lessons assume a computer, and the tools they use may not exist in iSH.

- **Choose the tools first.** Before you write a step, install and run each tool it needs in iSH. If one isn't there, change the step or teach it another way.
- **Use only bash, Python's standard library and packages from `apk`.** List the `apk add` line in the lesson's `README.md`.
- **Leave out USB and anything that opens a window or a web page.** Give web addresses as text to copy.
- **Keep commands light.** iSH is slow, so avoid big installs and long builds.
- **Do the whole lesson in iSH, start to finish.** A dry run only shows the steps, so it can't tell you whether they work.
- **Say so in the lesson's `README.md`:** "Runs on an iPad in iSH", once someone has done it there.

The rest of [the authoring guide](../do-nothing/AUTHORING.md) still applies.

## Use Codespaces to run lessons

A codespace is a Linux computer that you use in Safari. This project has a [setup file](../.devcontainer/devcontainer.json) for it, so bash, git and Python are ready when it opens.

1. Open your project on GitHub in Safari.
2. Tap **Code**, then **Codespaces**, then **Create codespace on main**.
3. In its terminal, run `./do-nothing/do-nothing check`.

A personal GitHub account includes [some free hours each month](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces). Stop the codespace at [github.com/codespaces](https://github.com/codespaces) when you finish, and delete it once your work is pushed.

## What an iPad can't do

Neither way can reach a Raspberry Pi Pico plugged into the iPad. You can write and check electronics lessons, but do the wiring and `mpremote` steps on a computer. If that computer accepts SSH, you can use it from iSH: `ssh you@its-address`.
