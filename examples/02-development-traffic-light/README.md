# Test a traffic light

Write the rules of a UK traffic light as a function, then let tests catch a mistake.

**You need:** Python 3.

## Lesson

```bash
./examples/02-development-traffic-light/teach.sh --help      # what's covered, modes, keys
./examples/02-development-traffic-light/teach.sh --dry-run   # read it all, run nothing
./examples/02-development-traffic-light/teach.sh             # step by step
```

## Files

| File | What it does | New idea |
|---|---|---|
| [`lights.py`](lights.py) | Works out the next light | functions, dictionaries |
| [`test_lights.py`](test_lights.py) | Checks the rules | unit tests |

## If something goes wrong

1. **`SyntaxError` after your edit:** a quote or a comma is missing on the line you changed.
2. **The tests still pass after you break it:** the file isn't saved.
