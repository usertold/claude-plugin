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

Keep `setup.recommend` off by default. Work from the user's goal and these instructions. Only for a user-requested documentation lookup, show the minimum product question first, without private data. If the connected tool discloses retention for improvement, explain the six-month retention of the question and answer and require explicit opt-in to that use for this question. Without approval, skip the lookup and continue helping. Never forward a conversation or use a lookup to collect feedback.

## 2. Find where they are

Call `projects.list`.

- **No projects**: call `organizations.list`. Say that a project for their site comes later, when they save a first test or make a recording link. Don't create one yet.
- **One or more projects**: name the one that fits their site. If several could fit, ask which.

If they already have Studies, `studies.list` shows which are draft, active, paused, or closed.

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
