# 04. Automation and headless mode

Run Grok with no screen: in scripts, git hooks and CI. Source: [headless mode docs](https://github.com/xai-org/grok-build/blob/main/crates/codegen/xai-grok-pager/docs/user-guide/14-headless-mode.md).

## The basics

```bash
grok -p "Explain this codebase"
grok -p "Generate a README" > README.md
grok -p "List the TODOs" --output-format json | jq -r '.text'
```

Output formats: `plain` (default), `json` (one object with `text`, `stopReason`, `sessionId`), and `streaming-json` (a live event stream).

## Keep it safe

Limit what it can do:

```bash
# read only
grok -p "Explain this codebase" --tools "read_file,grep,list_dir"

# no web, no edits
grok -p "Review this code" --disallowed-tools "web_search,web_fetch,search_replace"

# allow npm, block sudo
grok -p "Set up the project" --allow "Bash(npm*)" --deny "Bash(sudo*)"

# never delete
grok -p "Clean up this project" --deny "Bash(rm*)"
```

Only use `--yolo` (approve everything) inside a container or a throwaway checkout.

## Keep context between calls

```bash
ID=$(grok -p "Review the changes in this PR" --output-format json | jq -r '.sessionId')
grok -p "Now check for security issues" --resume "$ID"
```

## Recipes

**Review your changes before you push**

```bash
grok -p "Review these changes for bugs and security issues. Be specific.
$(git diff origin/main...HEAD)"
```

**Write a commit message**

```bash
grok -p "Write a short commit message for these changes:
$(git diff --staged)"
```

**Pre-commit check** (save as `.git/hooks/pre-commit`, then `chmod +x` it)

```bash
#!/bin/bash
RESULT=$(grok -p "Review staged changes for obvious bugs. Reply only OK if fine, or list the issues.
$(git diff --staged)" --tools "read_file,grep,list_dir")
if ! printf "%s" "$RESULT" | grep -qx "OK"; then
  echo "$RESULT"
  exit 1
fi
```

**Do the same thing to many files**

```bash
for file in src/*.js; do
  grok -p "Migrate $file from CommonJS to ES modules. Keep behaviour the same." --cwd "$PWD"
done
```

**Run in GitHub Actions**

```yaml
- uses: actions/checkout@v4
  with:
    fetch-depth: 0
- name: Install Grok Build
  run: |
    curl -fsSL https://x.ai/cli/install.sh | bash
    echo "$HOME/.grok/bin" >> "$GITHUB_PATH"
- name: Review
  env:
    XAI_API_KEY: ${{ secrets.XAI_API_KEY }}
  run: |
    grok -p "Review this PR for bugs: $(git diff origin/main...HEAD)" \
      --tools "read_file,grep,list_dir" --no-auto-update > review.md
```

Add `XAI_API_KEY` under your repo's Settings, then Secrets and variables, then Actions.

## Long jobs inside the app

- `/loop` repeats a prompt on a schedule
- `/workflow` runs saved multi-step workflows
- Grok can run commands in the background and tell you when they finish
