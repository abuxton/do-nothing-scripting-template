# Contributing

## Get set up

You need bash, git and Python 3. Pick whichever suits you:

- **Your own computer:** clone the repository. macOS's built-in bash is fine.
- **GitHub Codespaces:** press **Code**, then **Codespaces**, then **Create codespace on main**. The [setup file](.devcontainer/devcontainer.json) installs everything. VS Code's Dev Containers extension uses the same file.
- **An iPad:** use Codespaces to run things. [Working on an iPad](docs/ipad.md) covers that, and iSH for reading and small edits.

## Make a change

- **A lesson:** follow [the authoring guide](do-nothing/AUTHORING.md).
- **The tool in `do-nothing/`:** keep it working in bash 3.2, which is what macOS has. In a project made from the template, change the tool in [the template](https://github.com/abuxton/do-nothing-scripting-template) instead, because updating replaces that folder.

## Before you open a pull request

```bash
./do-nothing/do-nothing check    # every lesson
./do-nothing/tests/run.sh        # the tool, if you changed it
```

GitHub runs both on Linux and macOS for each pull request. A codespace has a newer bash, so the macOS run is the one that catches anything bash 3.2 can't do.
