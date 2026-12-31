<!-- What the web page adds after the steps in teach.sh. Everything else on the page comes from
     teach.sh, README.md and the lesson's scripts. After a change: ./do-nothing/do-nothing pages -->

## Your win

You can turn a log file into a summary, and save the commands as a script you can run again.

## Check yourself

### Why does `sort` come before `uniq -c`?

- [ ] uniq can only count whole numbers
- [x] uniq only counts repeats sitting together
- [ ] sort removes times from each line

Why: sorting puts the same colours together, so each one gets a single count.

### A command ends with exit code 1. What does that tell you?

- [ ] It printed exactly one line
- [ ] It worked the first time
- [x] Something in it went wrong

Why: 0 means it worked, and anything else means it didn't.

## Read next

[Pipes and Filters](https://swcarpentry.github.io/shell-novice/04-pipefilter.html), from Software Carpentry. Start at "Passing output to another command".

## Stuck, or curious?

Ask your coding agent: "How would I count the colours for one hour only?"
