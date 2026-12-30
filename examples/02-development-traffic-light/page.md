<!-- What the web page adds after the steps in teach.sh. Everything else on the page comes from
     teach.sh, README.md and the lesson's scripts. After a change: ./do-nothing/do-nothing pages -->

## Your win

You can write a rule as a function, and let a test tell you when a change breaks it.

## Check yourself

### You break the code on purpose and the tests still pass. What should you check first?

- [x] That you saved the file
- [ ] That Python is up to date
- [ ] That the light is green

Why: the tests read the file on disk, not what's in your editor.

### What is a unit test for?

- [ ] Making the program run faster
- [x] Checking that a small piece of code gives the right answer
- [ ] Finding spelling mistakes in comments

Why: when a small piece goes wrong, its test points straight at it.

## Read next

[Python's unittest documentation](https://docs.python.org/3/library/unittest.html). The "Basic example" near the top is enough for now.

## Stuck, or curious?

Ask your coding agent: "What should happen for a colour that doesn't exist, and how would I test it?"
