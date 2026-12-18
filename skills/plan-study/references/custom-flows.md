# Choose a custom flow

## Older servers

If `studies.create` does not advertise `questions`, older task shortcuts can add an unwanted conversation. Use `title` and a version 2 `script` matching the approved plan. Use one `observe` with the supplied instruction for a silent task. Use one `talk` for voice questions, with the exact ordered questions and their limit in `talk.system_prompt`. Include both in that order only when requested. Use `goals: []` within the script when no goal was supplied. Preserve the approved URL or exact placement. Never add a welcome, closing or follow-up just to fit a template.

## Custom design

| The question is about… | Shape | `talk.research_mode` |
|-|-|-|
| A real task: onboarding, setup, checkout, pricing choice | `speak → observe → talk → speak` | `usability_debrief` |
| How people handle a problem today | 2–4 focused `talk` segments | `discovery` |
| Why someone adopted, kept, or left a tool | `talk` built around one decision story | `jtbd_switch` |
| Whether an idea, mockup, or message is understood | `talk`, interpretation before explanation | `concept_reaction` |

Examples for a requested custom design. Adapt one to the user's goal and show it for approval.

- Discovery — “Tell me about the last time you tried to solve this.”
- Onboarding — “Create your first report.” If a debrief was requested, ask what they expected next.
- Switching — “What happened the day you decided to switch?”
- Pricing — “Choose a plan for a team of five. Stop before checkout.”
- Concept testing — “What would you expect to happen here?”
- Feature requests — “What were you trying to do when you needed that?”

## Write the script

Use StudyScriptV2: `{"version": 2, "goals": [...], "segments": [...]}`. Every segment has a unique `id`, a `title`, and a `mode`.

- **Goals**: 1–5 concrete objectives, each with a stable `id`. "Understand the user" is too broad; "Learn where first-time buyers hesitate during checkout and what they expected instead" works. Assign every goal to at least one `talk` segment through `talk.goals`.
- **`speak`**: short fixed copy in `speak_text`, for a welcome, a task, or a close.
- **`observe`**: a participant-facing `instruction` that states the outcome and never the route ("Create your first report", not "Click Reports, then New"). Put the expected flow, product terms, and likely failure points in `conductor_context`; participants never see it. Always set a `max_duration_s` safety limit. Add `advance_when` only as `url:<substring>` or `action:<selector>` when the product has a clear completion signal; the validator accepts no other form. Participants can always press Done; that is built in, not an `advance_when` value.
- **`talk`**: a `talk.system_prompt` that names the concrete behavior to ask about. Ask about the most recent real occurrence before opinions or hypotheticals, one question at a time, without suggesting fixes. In a debrief after `observe`, keep experimental capabilities off unless specifically requested.

Use the user's real product names and terms. Don't invent features, pages, or URLs. When you don't know a completion URL, leave `advance_when` out (participants press Done, and `max_duration_s` bounds the task) and say that a URL rule can be added later.

Use `studies.validate_script` for explicit validation or a custom script before saving. Resolve errors. For an approved new draft, send `title` and `script` instead of `task`, `questions`, `goal` or `followUpQuestions`. Use `website` if supported for a single page. Otherwise use the approved origin in `allowedOrigins` and an exact pathname in `visibility.rules`. Do not mix the two placement formats. Show JSON only on request.
