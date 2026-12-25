# Count things with a pipeline

Turn a log file into a summary, one command at a time, then save the commands as a script.

**You need:** a terminal.

## Lesson

```bash
./examples/01-scripting-traffic-log/teach.sh --help      # what's covered, modes, keys
./examples/01-scripting-traffic-log/teach.sh --dry-run   # read it all, run nothing
./examples/01-scripting-traffic-log/teach.sh             # step by step
```

## Files

| File | What it does | New idea |
|---|---|---|
| [`lights.log`](lights.log) | The data: a time and a colour on each line | |
| [`01_summary.sh`](01_summary.sh) | Count each colour | pipes, `sort`, `uniq -c` |
| [`02_when.sh`](02_when.sh) | List when one colour was lit | arguments, exit codes |

## If something goes wrong

1. **The same colour is listed several times:** `sort` is missing before `uniq -c`.
2. **`Permission denied`:** run it with `bash 01_summary.sh`, or make it executable with `chmod +x`.
