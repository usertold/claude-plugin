---
name: get-started
description: Use when someone wants feedback from their users, wants to set up or connect UserTold, asks what UserTold can do for their product, or isn't sure where to start — for example "I want to know why people drop off", "set up UserTold on my site", "how do I see what users do with this?"
---

# Get started with UserTold

Help the user choose a first test. Keep the next step small.

Before calling a UserTold tool, check that the MCP connector is available. If a call is needed and the tools are missing, tell the user to authorize UserTold (`/mcp` in Claude Code, or add the UserTold connector in Claude.ai; it signs in with their UserTold account) and stop.

## 1. Check what the user wants to learn

Use UserTold for feedback from real people. For a design critique from a file alone, simulated reactions, or recruitment from a panel, explain the limitation without calling a tool. If the intent is unclear, ask whether the user wants to invite real participants.

For a website test, use the page and task the user gave. If either is missing, suggest one concrete task and ask which page visitors should try. Explain that they can invite their own visitors with one script or send a link to someone they know.

For a planning question, show one invitation, visitor task, success criterion and follow-up using `plan-study`. Stop before tool calls unless the user also asked for a lookup or account action.

Use `setup.recommend` only for a requested documentation lookup with the approved product question. Leave out personal data, secrets and conversation history. A lookup never authorizes feedback.

## 2. Check the account when needed

For account setup or an explicit project check, use `projects.list`. If more than one project fits, ask which to use. Check `studies.list` for existing drafts before offering a new one. An empty account can still plan an interview.

## 3. Route

| They want to… | Next |
|-|-|
| Understand a specific behavior on their own site or app ("why do trial users stop before…") | `plan-study` drafts a test |
| Put a drafted test in front of visitors, or fix "my test isn't showing up" | `launch-study` |
| See one specific person (a friend, a customer) try a page, on any website | `record-a-session` |
| Know what came back from tests already run | `review-results` |
| Fix what users got stuck on | `fix-from-findings` |

Say in one or two sentences what will happen next, then continue with that skill. If the request is still open ("I just want feedback"), suggest the smallest useful start: one test on one important flow, or one recording link sent to one customer.

## Boundaries

- Setup is read-only. Creating projects, saving tests, and turning them on happen in the skills above, each with the user's approval.
- If the user asks about something UserTold doesn't do, such as surveys or recruiting strangers, say so plainly and don't call UserTold tools for it.

## Optional product feedback

If the user identifies a gap in UserTold during first setup, help them first. Once at most, offer to draft a one-sentence suggestion about what they came to do and what would help. Skip this if they decline, move on, or just want to set up a test. Keep feedback separate from any approval to save or launch.

Show the exact message (up to 160 characters), explain that the UserTold team receives it linked to their account and it cannot be recalled, and ask whether to send it. Only after explicit approval of that message, call `feedback.submit` with category `suggestion` and that summary alone. Never include conversation history, site URLs, names, credentials or participant details. Never infer consent from installation, OAuth or a request for help.

If an older setup tool reports retention for improvement, explain the duration and get explicit permission for that use before sending the question. Otherwise skip that lookup.
