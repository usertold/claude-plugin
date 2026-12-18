---
name: plan-study
description: For "can you set this up?" show a preview with no tools. Save only an explicitly approved draft. Use for silent website tasks, voice questions alone or questions after a task, including signup, pricing and onboarding. For launch and placement changes use launch-study.
---

# Plan a website interview

## Preview only the requested interview

An initial “set this up” request about a product question is a preview. Make **zero MCP calls** until the user asks to save, inspect the account, check installation or validate a custom flow. Use what the user already gave. Show the proposed invitation and scope in plain language. Visitors choose whether to participate and record. UserTold works with people the owner can reach. It supplies no panel.

- **Watch a task.** “Choose a plan for five people. Stop before checkout.” State what success looks like without explaining the route. No voice interview or extra questions.
- **Ask questions.** “What brought you here?” Keep the author's wording and order. No task, invented goal or mandatory web page.
- **Do both.** Show the task first, then the approved voice questions in order.

If the owner only gives a broad goal, propose one concrete approach. For a workflow problem, include a neutral task, an observable success criterion and a clearly optional question about the attempt. Ask which parts to save. Keep unapproved suggestions out of the draft. Do not ask for a separate goal, title or screening form.

A path like `/pricing` is enough to plan. Confirm the full HTTPS URL without credentials, query or fragment before saving a page-specific draft. Never broaden placement silently. Without page rules, explain that the invitation could appear wherever the project widget is installed once activated.

## Save a draft only when requested

One approval covers one draft. Each `studies.create` call can create another copy. Never use creation to verify a save. If this request already returned a study reference, report that draft and stop.

1. Use `projects.list` to find the intended project. For a new project get `organizationRef` from `organizations.list` and confirm creation. If `projects.create` advertises `includeStarterStudy`, pass `false` for a custom first interview.
2. Check `studies.list` for a matching draft, including a starter. Inspect the intended match with `studies.get`. Ask before replacing it. On an approved edit use `studies.update` with just the changed fields. Preserve scripts, page rules and invitations unless changing them was authorized. If the outcome is uncertain, use read-only lookups to reconcile it and report any uncertainty. Do not retry the write without fresh approval.
3. If the live schema includes `questions`, call `studies.create` once with `projectRef` and exactly the approved fields. For observation send `task` alone. For a voice interview send `questions` alone (one to five, up to 500 characters each). For both send `task` and `questions`. Omit unused fields. A stated success criterion such as “check whether they can identify a suitable plan” is an explicit `goal`. Include that goal as research context. Never invent a goal or ask it aloud as an extra question. Pass `website` for one page. No `script`, `goals`, `followUpQuestions` or separate validation call is needed. If `questions` is missing from discovery, use the [custom flow fallback](references/custom-flows.md) to preserve the approved steps.
4. The built-in launcher needs no custom fields. Label suggested invitation copy as a proposal. To save approved custom copy, include a complete `invitation` from the live schema. Never claim proposed copy was applied without verifying it. Share a direct link only when the server returns one and explain whether it is active.
5. A response with `studyRef` and `status: "draft"` confirms success, even when `idempotentMatch` is false. Report the returned reference, title, requested placement and that collection is off. Stop here. If the user asks for verification, read that reference with `studies.get`. A missing entry or mismatched readback never authorizes another create. Activation needs separate, explicit approval.

## Custom flows

For multiple tasks, custom interview logic, scripted speech or older tools, read [custom flows](references/custom-flows.md). Show the flow in plain language. Use JSON only when requested.

If a tool is needed and missing, connect UserTold in `/mcp` in Claude Code or the Claude connector settings. Never ask for a token. Only call `setup.recommend` for a requested documentation lookup using an approved product question stripped of personal data and secrets. Never send a conversation or use a lookup as feedback.

Use `launch-study` to verify installation and review placement. Never activate from this skill.

If an older setup tool reports retention for improvement, explain the duration and get explicit permission for that use before sending the question. Otherwise skip that lookup.
