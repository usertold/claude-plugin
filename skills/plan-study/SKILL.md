---
name: plan-study
description: For "can you set this up?" show a preview with no tools. Save only an explicitly approved draft. Use for a visitor task, pricing choice, signup friction, onboarding, switching or concept feedback. For launch and placement changes use launch-study.
---

# Plan a website interview

## One page, one task

First decide whether the user already approved a specific draft. An initial “set this up” request for a product question is a preview, even when it names the product and domain. In that case make **zero MCP calls**. Do not look up projects or check for existing drafts until the user asks to save, inspect an existing study or check installation. Stop after the preview and request approval to save. Handle explicit validation requests separately.

Use the information in the request. Offer a concrete preview in plain language. Show a page, a suggested invitation, a neutral task, an observable success criterion and a follow-up. Explain that visitors choose whether to participate and record. UserTold relies on visitors or customers the owner can reach. It supplies no panel.

For example, on a pricing page:

- Invitation — “Help us improve how we explain our plans.”
- Task — “Choose a plan for a team of five. Stop before purchasing.”
- Success — the visitor identifies a plan that supports five people and can explain why.
- Follow-up — “What, if anything, made the choice difficult?”

Describe the outcome without teaching the route. Ask only for missing details that affect the decision. A path such as `/pricing` is enough to plan. Before saving a page-specific test, confirm its full HTTPS URL without credentials, query or fragment. Never silently expand a single page to the whole site.

## Save a draft only when requested

1. Use `projects.list` to find the intended project. For a new project get `organizationRef` from `organizations.list` and confirm creation. If `projects.create` advertises `includeStarterStudy`, pass `false` for a custom first interview.
2. Check `studies.list` for a matching draft, including a starter. Inspect the intended match with `studies.get`. Ask before replacing it. On an approved edit use `studies.update` with just the changed fields. Preserve scripts, page rules and invitations unless changing them was authorized. After an uncertain write, check the list before retrying.
3. For a new single task, call `studies.create` once with `projectRef`, `task`, `goal`, `website` and optional `followUpQuestions`. Put the success criterion in the goal. The server validates on save, observes the task and follows up. Omit `script`, `goals`, `visibility` and `allowedOrigins` on this path. If the connected schema lacks these short inputs, use the advanced flow with an exact page rule and the approved origin.
4. The built-in launcher needs no custom fields. Label suggested invitation copy as a proposal. To save approved custom copy, include a complete `invitation` from the live schema. Never claim proposed copy was applied without verifying it. Share a direct link only when the server returns one and explain whether it is active.
5. Report the saved draft and page. Confirm that collection is off. Activation needs separate, explicit approval.

## Custom flows

For multiple tasks, a conversation about a past decision, scripted speech, or older tools, read [custom flows](references/custom-flows.md). Show the flow in plain language. Use JSON only when requested.

If a tool is needed and missing, connect UserTold in `/mcp` in Claude Code or the Claude connector settings. Never ask for a token. Only call `setup.recommend` for a requested documentation lookup using an approved product question stripped of personal data and secrets. Never send a conversation or use a lookup as feedback.

Use `launch-study` to verify installation and review placement. Never activate from this skill.

If an older setup tool reports retention for improvement, explain the duration and get explicit permission for that use before sending the question. Otherwise skip that lookup.
