# 03. Using Grok Build well

The difference between "AI wrote junk" and "AI saved me a day" is mostly how you drive it.

## 1. Plan first for anything real

Press `Shift+Tab` once, or type `/plan add login with email`.

In plan mode Grok can only read. It looks around your code, then writes a plan with:

- why the change is needed
- the approach it picked
- which files it will touch
- how to test it

You then get a review screen:

| Key | Action |
| --- | --- |
| `a` | Approve and start building |
| `s` | Send it back with your notes |
| `c` | Comment on one line of the plan |
| `q` | Throw the plan away |

**Use plan mode when** there's more than one sensible way to do it (auth, caching, real-time updates, a big refactor).
**Skip it when** the fix is obvious (a typo, a small bug, a test).

## 2. Write prompts like a ticket, not a wish

Bad:

```text
make the app faster
```

Good:

```text
@src/api/products.ts the /products endpoint takes ~2s.
find out why. if it's the db query, add an index or fix the query.
done means: same output, under 300ms locally, and `npm test` passes.
don't change the response shape.
```

A good prompt has: **where** (files), **what** (the goal), **done** (how you'll check), **limits** (what not to touch).

## 3. Read every diff

Grok asks before it edits files or runs commands. Keep it that way while you're learning.

- `Ctrl+O` or `/always-approve` turns on always-approve. Use it only in a throwaway branch or worktree.
- `grok --sandbox workspace` stops it from writing outside your project folder.
- Made a mess? `/rewind` (or `/undo`) takes the conversation back to an earlier turn.

## 4. Keep each session about one thing

Long sessions get confused. When you switch tasks:

- `/new` for a fresh start
- `/compact` to squash a long conversation and keep going
- `/context` to see how full the context is

## 5. Use helper agents for big jobs

Grok can start **subagents**: separate helpers with their own memory, working at the same time. It decides when to use them, but you can ask:

```text
use subagents: one to find every place we call the old payments API,
one to read the new API docs, then write a migration plan.
```

Built-in types: `general-purpose` (can edit), `explore` (read only, good for research), `plan` (writes plans). Manage them with `/agents`.

## 6. Work in a separate branch

```bash
grok --worktree=feature-x "build the settings page"
```

It works in its own git worktree, so your main folder stays clean. Run two of these at once for two tasks.

## 7. Teach it once with skills

A skill is a folder with a `SKILL.md` file that explains how to do one task your way. Grok uses it when the task comes up.

```text
.grok/skills/review/SKILL.md      # this repo
~/.grok/skills/review/SKILL.md    # all your projects
```

See [`templates/skills/review/SKILL.md`](../templates/skills/review/SKILL.md). Type `/skills` to see what's loaded.

## 8. Connect your tools with MCP

MCP servers give Grok new tools, like GitHub, a database or Sentry.

```bash
grok mcp add --transport http sentry https://mcp.sentry.dev/mcp
grok mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem /path/to/dir
grok mcp list
grok mcp doctor
```

Use `--scope project` to save it in `.grok/config.toml` so your team gets it too. Put secrets in environment variables (`${VAR}`), never in that file.

## 9. Other commands worth knowing

| Command | What it does |
| --- | --- |
| `/model` | Switch model |
| `/effort` | Think harder or faster |
| `/cost`, `/usage` | See what you've spent |
| `/resume`, `/sessions` | Go back to old work |
| `/goal <objective>` | Keep working toward one goal until it's verified done |
| `/deep-research <question>` | Long research report in the background |
| `/remember` | Save a fact for future sessions (memory is off by default) |
| `/tutorial`, `/tour` | Built-in walkthroughs |
| `/doctor` | Check your setup |

## Common mistakes

1. **Accepting a diff you didn't read.** It will happily delete a test to make the suite pass.
2. **One huge prompt for a whole app.** Break it into steps you can check.
3. **No tests.** If there's no test, you can't tell if it worked. Ask it to write one first.
4. **Fighting it in chat.** If you correct it three times, the rule belongs in `AGENTS.md`.
5. **Pasting secrets into the prompt.** Use environment variables.
