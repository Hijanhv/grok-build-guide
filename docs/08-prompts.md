# 08. Prompt library

Copy, then change the parts in `<angle brackets>`.

## Understand a new codebase

```text
I just joined this project. Explain:
1. what it does, in 3 sentences
2. the main folders and what each one is for
3. how a request flows from <entry point> to the database
4. how to run it and run the tests
Don't change any files.
```

## Fix a bug

```text
Bug: <what happens> when <steps>. Expected: <what should happen>.
Error: <paste the error>
First write a test that fails because of this bug. Then fix it.
Run the tests and show me they pass. Don't change unrelated code.
```

## Build a feature (with plan mode on)

```text
/plan Add <feature> to <part of the app>.
Users should be able to <action>.
Done means: <how you'll check it>.
Use the existing patterns in @<similar file>.
Add tests.
```

## Write tests

```text
@<file> write tests for this file. Cover the normal case, empty input,
and the error cases. Use the same test framework the project already uses.
Run them and fix any test that fails because the test is wrong, not the code.
Tell me if a test fails because the code is wrong.
```

## Refactor safely

```text
@<file> is too long. Split it into smaller pieces without changing behaviour.
Run the tests before and after. If there are no tests for this file,
write them first.
```

## Review my changes

```text
Review my uncommitted changes like a strict senior engineer.
List bugs, security issues and missing tests, most serious first.
Give file and line for each. Don't fix anything yet.
```

## Big job with helpers

```text
Use subagents for this.
- one explores and lists every file that uses <old thing>
- one reads the docs for <new thing>
Then combine what they find into a step by step migration plan.
```

## Speed up something slow

```text
<page or endpoint> is slow (about <time>). Find out why before changing
anything. Show me the evidence. Then suggest the smallest fix.
```
