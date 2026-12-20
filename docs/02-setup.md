# 02. Setup in 10 minutes

All commands are from the [official user guide](https://github.com/xai-org/grok-build/tree/main/crates/codegen/xai-grok-pager/docs/user-guide).

## 1. Install

macOS, Linux, or Windows with Git Bash:

```bash
curl -fsSL https://x.ai/cli/install.sh | bash
```

Windows PowerShell:

```powershell
irm https://x.ai/cli/install.ps1 | iex
```

Check it worked, and update any time:

```bash
grok --version
grok update
```

## 2. Sign in

```bash
cd your-project
grok
```

The first time, it opens your browser to sign in with your grok.com account. It remembers you after that.

No browser (a server, or CI)? Use an API key from the xAI console instead:

```bash
export XAI_API_KEY="xai-..."
grok
```

Never commit this key. Keep it in your shell profile or your CI secrets.

## 3. Learn the screen

- **Top:** the conversation. Your messages, Grok's replies, every command it runs, every file it edits.
- **Bottom:** where you type.

| Key | What it does |
| --- | --- |
| `Enter` | Send |
| `Shift+Tab` | Switch mode: Normal, then Plan, then Always-approve |
| `Ctrl+C` | Stop the current turn |
| `Tab` | Move between the prompt and the conversation |
| `Esc` `Esc` | Clear the prompt, or rewind to an earlier turn |
| `Ctrl+N` | New session |
| `/` | Open the command list |

## 4. Your first change

Try a safe, small task so you can see how it works:

```text
@README.md read this and fix any typos or broken formatting. show me the diff first.
```

`@` opens a file picker. You can attach a whole file (`@src/app.ts`), some lines (`@src/app.ts:10-50`) or a folder (`@src/`).

Grok will ask before it edits a file or runs a command. Read the diff, then say yes.

## 5. Add your project rules

Copy [`templates/AGENTS.md`](../templates/AGENTS.md) into the root of your project and edit it. Grok reads it at the start of every session. Put in how to run tests, your code style, and anything it keeps getting wrong.

Rules can live in three places. The deeper one wins:

```text
~/.grok/AGENTS.md          # for all your projects
<repo>/AGENTS.md           # for this repo
<folder>/AGENTS.md         # for one folder
```

## 6. Coming from Claude Code?

Grok reads `CLAUDE.md` and your `~/.claude/skills/` folder by default. Run `/import-claude` to bring over more of your setup.

## Useful launch options

```bash
grok "fix the failing auth test and run it"   # start with a prompt
grok -c                                       # continue your last session
grok --resume <session-id>                    # resume a specific session
grok --worktree=feat "add dark mode"          # work in a separate git worktree
grok --sandbox workspace                      # only allow writes inside this folder
grok -m <model>                               # pick a model
```
