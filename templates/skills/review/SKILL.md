---
name: review
description: Review code changes for bugs, security issues and missing tests. Use when the user asks for a review, or before a commit or pull request.
---

# Code review

1. Get the changes with `git diff` (uncommitted) or `git diff origin/main...HEAD` (branch).
2. Read every changed file in full, not only the diff lines, so you understand the context.
3. Look for, in this order:
   - bugs: wrong logic, missing null checks, off-by-one, race conditions
   - security: secrets in code, injection, missing auth checks, unsafe input
   - missing or weak tests
   - anything that breaks existing callers
4. Report each finding as: severity, file:line, what's wrong, how to fix it.
5. Most serious first. Skip style nitpicks unless asked.
6. Don't change any files. Only report.

Copy this folder to `.grok/skills/review/` in your repo or `~/.grok/skills/review/` for all projects.
