# 05. Grok Bot: using it the best way

Grok Bot is an AI teammate with its own cloud computer. It works in Slack or Teams, signs in to your apps, and keeps going 24/7. Official page: [x.ai/bot](https://x.ai/bot).

## What it's good at

| Job | Example |
| --- | --- |
| Support | Read escalated tickets, find questions the help bot couldn't answer, write the answers |
| Reports | Pull last week's signups from 3 dashboards and post a summary every Monday |
| Finance and ops | Match invoices to purchase orders and flag the ones that don't match |
| Sales | Before renewals, pull each account's usage and draft a proposal |
| Meetings | Join the call, take notes, send follow-ups |
| Research | Watch competitors' pricing pages and tell you when something changes |

## How to get the most out of it

**1. One Bot, one job.** A "Support Bot" and a "Report Bot" do better than one Bot that does everything. Add another Bot when the work grows.

**2. Show it once.** Do the task while it watches. It remembers the steps and repeats them.

**3. Give it a clear finish line.**

```text
every monday at 9am: pull signups, active users and churn for last 7 days
from <dashboard>. post 5 bullet points in #metrics. flag anything that
moved more than 20% from the week before.
```

**4. Make it ask before anything risky.** Sending emails to customers, paying, deleting, or changing settings should need your OK. Say it in the instructions.

**5. Correct it in the thread.** It saves what you tell it ("Acme only signs annual") and uses it next time.

**6. Start small.** Begin with read-only jobs (reports, summaries). Give it write access after it has earned your trust.

## Safety checklist

- Give each Bot its own logins with the fewest permissions it needs. Never your personal password.
- Don't give it access to bank accounts or payment methods.
- Check its work every day for the first week.
- Remember: anything a Bot can read, it can repeat. Keep private data out of channels it reads unless it needs it.

## Learn from the people who built it

- [Official guides, by team](https://grok.com/guides/bot): 47 step-by-step guides for sales, support, marketing, engineering, design and more, with the prompts.
- [Marketplace](https://x.ai/bot/marketplace): ready-made bots you can install and change.
- [Grok Bot Field Notes](https://github.com/unicodef1wn/grokbot-field-notes): rules, role playbooks and 40 failures from the Grok Bot team's 72-hour live build. Read `ANTIPATTERNS.md` before you build your second bot.
- [Approvals, security and privacy](https://docs.x.ai/grok-bot/approvals-security-and-privacy): read this before you connect real accounts.
- Free courses: [Introduction to Grok Bot](https://learn.grok.com/courses/introduction-to-grok-bot) and [Grok Bot Best Practices](https://learn.grok.com/learn/article/grok-bot-best-practices).

More in [RESOURCES.md](../RESOURCES.md#grok-bot-official-docs).

## Grok Bot vs Grok Build

Grok Bot is for work in apps and browsers. For real changes to code, use Grok Build (see [01](01-what-they-are.md)).
