# Project rules

Copy this file to the root of your project as `AGENTS.md` and edit it.
Grok Build reads it at the start of every session.

## About this project
- What it does: <one sentence>
- Stack: <e.g. Next.js 15, TypeScript, Postgres>

## Commands
- Install: `<npm install>`
- Run: `<npm run dev>`
- Test: `<npm test>`
- Lint: `<npm run lint>`

## Rules
- Run the tests after every change. Don't say it's done if they fail.
- Write a test for every bug fix.
- Don't add new dependencies without asking.
- Don't edit generated files: <list them>.
- Never put secrets in code. Use environment variables.
- Keep changes small. One task per change.

## Style
- <e.g. functional components, no default exports>
- Follow the patterns in the nearest similar file.
