# Grok Build Guide

Everything I wish I knew before my first Grok Build meetup, in one place.

How to set up Grok Build, how to get good results from it, what Grok Bot is for, which free Grok University courses to take, and honest ways to earn money with these tools.

Every command here comes from the official docs. Every link is checked by a script in this repo.

---

## Start here

| If you want to... | Read |
| --- | --- |
| Know what Grok Build and Grok Bot are, and which one you need | [01. What they are](docs/01-what-they-are.md) |
| Install Grok Build and make your first change | [02. Setup in 10 minutes](docs/02-setup.md) |
| Stop getting messy results | [03. Using Grok Build well](docs/03-use-it-well.md) |
| Run it from scripts, CI or git hooks | [04. Automation and headless mode](docs/04-automation.md) |
| Hand off non-coding work to an AI teammate | [05. Grok Bot](docs/05-grok-bot.md) |
| Learn for free and earn badges | [06. Grok University path](docs/06-grok-university.md) |
| Turn these tools into income | [07. Making money](docs/07-making-money.md) |
| Copy prompts that work | [08. Prompt library](docs/08-prompts.md) |
| Hear what came up at the meetup | [09. Meetup notes](docs/09-meetup-notes.md) |
| Find every official link | [RESOURCES.md](RESOURCES.md) |

Ready-to-copy files live in [`templates/`](templates/): an `AGENTS.md` for your project and a code review skill.

---

## The 60 second version

```bash
# 1. install (macOS / Linux / Git Bash)
curl -fsSL https://x.ai/cli/install.sh | bash
grok --version

# 2. open your project and start
cd my-project
grok
```

Then:

1. Press `Shift+Tab` once to turn on **plan mode**. Grok reads your code and writes a plan before it touches anything.
2. Press `a` to approve the plan, or `s` to ask for changes.
3. Read every diff before you accept it.
4. Put your rules in an `AGENTS.md` file so you never repeat yourself.

That's most of the skill. The rest of this guide is the details.

---

## The three rules that matter most

1. **Plan before code.** For anything bigger than a small fix, use plan mode. A bad plan is cheap to fix. A bad 600 line diff is not.
2. **Give it context, not just orders.** Attach the files with `@`, say what "done" looks like, and say how to test it.
3. **You own what ships.** The agent writes the code. You read it, run it, and put your name on it.

---

## The best links, if you only open five

1. [Grok Build docs](https://docs.x.ai/build/overview): the official manual
2. [Getting Started With Grok Build](https://learn.grok.com/courses/getting-started-with-grok-build): free course with a badge
3. [Grok Bot guides](https://grok.com/guides/bot): 47 official guides with prompts, by job
4. [Grok Bot Field Notes](https://github.com/unicodef1wn/grokbot-field-notes): what the Grok Bot team learned building live for 72 hours
5. [xAI Cookbook](https://github.com/xai-org/xai-cookbook): official examples for building on the API

All 100+ checked links, sorted: [RESOURCES.md](RESOURCES.md)

---

## Contributing

Found a broken link, a wrong command, or a better prompt? Open an issue or a pull request. Run `./scripts/check-links.sh` before you send it.

## License

[MIT](LICENSE). Grok, Grok Build, Grok Bot and Grok University are products of xAI / SpaceXAI. This is an independent community guide and is not affiliated with them.
