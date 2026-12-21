# 01. What Grok Build and Grok Bot are

People mix these two up all the time. They do different jobs.

## Grok Build

A coding agent that runs in your terminal. You type what you want, and it reads your code, runs commands, edits files and searches the web to get it done.

- Open source: [xai-org/grok-build](https://github.com/xai-org/grok-build), written in Rust, Apache-2.0 license
- Runs as a full-screen terminal app (`grok`)
- Can also run with no screen at all for scripts and CI (`grok -p "..."`)
- Plugs into editors like Zed through the Agent Client Protocol (ACP)
- Works on macOS, Linux and Windows

If you have used Claude Code, Codex or Cursor's agent, it's the same kind of tool. It even reads `CLAUDE.md` files and Claude or Cursor skill folders, so switching is easy.

**Use it for:** writing features, fixing bugs, writing tests, refactoring, explaining a codebase you just joined, and code review.

## Grok Bot

An AI teammate for the rest of your work. Each Bot gets its own computer in the cloud, with a browser, files and a terminal, so it keeps working when your laptop is closed.

- Lives in Slack or Microsoft Teams, like a coworker
- Can sign in to your apps and websites once, then use them on its own
- You can show it a task once and it repeats it
- Can join Google Meet, Zoom or Teams calls and follow up after
- Several Bots can hand work to each other

**Use it for:** support tickets, reports, invoice checks, research, follow-ups, and anything you do every week in a browser.

Official page: [x.ai/bot](https://x.ai/bot)

## Which one do you need?

| You want to... | Use |
| --- | --- |
| Change code in a repo | Grok Build |
| Run checks on every pull request | Grok Build (headless mode) |
| Answer support tickets every morning | Grok Bot |
| Pull numbers from 3 dashboards into a weekly report | Grok Bot |
| Build an app for a client | Grok Build |
| Keep that client's inbox and CRM tidy after | Grok Bot |

## How to get access

Both need a Grok account. Plans and prices change often, and different articles report different numbers, so check the official [plans page](https://cursor.com/help/grok-bot/plans) before you pay. For Grok Build you can also sign in with an xAI API key and pay per use (see [Setup](02-setup.md)).
