# UserTold for Claude

Find out why visitors get stuck on your website. Add one script, choose a page and invite your own visitors to try a task. They decide whether to take part. UserTold does not recruit participants.

For example, ask Claude to draft a test for your signup page. Review the invitation and task, then decide when to show it. With permission, [UserTold](https://usertold.ai) records visitors’ actions and voice. Visitors can share their screen on supported desktop browsers. An optional voice interview can ask what they expected to happen.

Review each quote alongside the recorded moment. Claude can help you turn recurring problems into fixes for your site.

## What's inside

| Component | What it does |
|-|-|
| **UserTold connector** | Remote MCP server at `https://mcp.usertold.ai/mcp`. You sign in with your UserTold account over OAuth. |
| **get-started** skill | For "I want feedback from my users" or "set up UserTold". Suggests a first task and checks your project when needed. |
| **plan-study** skill | Preview a silent task, voice questions, or both. You choose the steps. You can preview it without connecting an account. UserTold validates the interview when you save a draft. |
| **launch-study** skill | Adds the UserTold script once to your site's shared layout, checks a deployed page, sets where the invitation appears, and turns the test on only after you say so. |
| **record-a-session** skill | Makes a recording link for one specific person, such as a friend or a customer, on any website. You decide who gets the link. |
| **review-results** skill | Reads the recordings and transcripts before summaries, groups repeated problems into findings, and sends a finding to GitHub or Linear only when you ask. |
| **fix-from-findings** skill | Takes a reviewed finding, reads the moments behind it, finds the code involved, and proposes a fix that you approve. |
| **check-in** command | `/usertold:check-in` summarizes where things stand: finished sessions, moments not yet grouped, processing failures, and findings ready to work on. Repeated in the same conversation (for example with `/loop`), it reports what changed. |

## Getting started

1. Install the plugin.
   - In Claude Code, run `/plugin install usertold --marketplace usertold/claude-plugin`. On older versions, run `/plugin marketplace add usertold/claude-plugin` and select UserTold from the plugin menu.
   - On claude.ai and in Cowork: once the plugin is listed in the Claude directory, add it from **Customize > Plugins**.
2. Connect the UserTold connector when prompted and sign in. Sign up at [usertold.ai](https://usertold.ai/login) if you don't have an account.
3. Choose what to observe or ask.
   - "Have visitors choose a plan for five people on /pricing. Just watch, no questions."
   - "Ask visitors what they came here to do and what was missing. No task."
   - "On /signup, invite new visitors to create an account and ask what confused them. Show me the invitation and installation steps before anything goes live."
   - "Put the onboarding test live on app.example.com."
   - "Get a recording of a customer trying our pricing page."
   - "What did people run into in last week's checkout tests? What should we fix first?"
   - "Fix the top finding."

In Claude Code you can repeat the check-in while you work, for example `/loop 2h /usertold:check-in`.

## What it accesses and sends

This plugin contains skills and a command (plain-text instructions), a reference to the UserTold MCP server, a marketplace file, an icon, and eval fixtures with mock data. It runs no code on your machine and bundles no packages.

- **Connector traffic.** All tool calls go to UserTold at `https://mcp.usertold.ai/mcp`, under your UserTold account and its permissions. They read and change the projects, studies, interviews, recordings, evidence, and findings in your UserTold workspace.
- **Setup guidance is optional and off by default.** You can plan an interview without sending a question to the setup advisor. To request a documentation lookup, approve the short question first. If the connected server says it retains these questions for improvement, the advisor stays off unless you explicitly agree to that use for this request.
- **Your website.** `launch-study` may edit your codebase to add the UserTold widget with your public project key. To check the install, it asks UserTold to fetch one public page of your site (`projects.verify_widget_installation`); the plugin itself makes no requests. The widget it installs runs in your visitors' browsers. It connects to usertold.ai. When the participant turns on the mic (think-aloud or the optional voice conversation), their browser streams the audio directly to OpenAI's realtime API for transcription and, in a voice conversation, for spoken replies. Both are named in the UserTold [Privacy Policy](https://usertold.ai/privacy). The plugin itself sends nothing there.
- **Recording links.** `record-a-session` creates a link; it never sends it to anyone. The participant installs the UserTold Chrome extension and needs no UserTold account. A recording is shared only when you explicitly ask for a viewing link, and anyone holding that link can watch it for 30 days unless you revoke it.
- **Your code.** `fix-from-findings` reads and edits files in your repository only through Claude's normal file tools and approvals. It sends no code to UserTold.
- **Templates.** `plan-study` may read public guide pages on usertold.ai for script templates. Nothing about your project is sent in those requests.
- **Third parties.** Nothing goes to GitHub or Linear unless you explicitly send a finding (`findings.send`). That uses the integration configured in your UserTold project and creates an issue that can't be recalled.
- **Feedback is optional and off by default.** You can suggest an improvement by saying “Tell UserTold I wanted to preview the signup invitation on mobile.” Review and approve the message before it goes to the UserTold team. The report is linked to your account and cannot be recalled.

Turning a test on puts an invitation in front of your site's visitors. User tests are billed by recorded time to your UserTold balance under the [current pricing](https://usertold.ai/pricing), once a session finishes processing with a recording and transcript. Abandoned or failed sessions aren't charged. The skills never turn a test on without your explicit go-ahead.

Participant recordings and transcripts are processed under the UserTold [Privacy Policy](https://usertold.ai/privacy) and [Terms](https://usertold.ai/terms).

## Testing the plugin

The cases in `evals/` use mock responses for every UserTold tool. Choose local-only reporting for Claude Code plugin evaluations. Otherwise Claude Code may publish the report to claude.ai. For a repeatability check, use three runs and two parallel jobs.

Refresh the tool definitions in `evals/mocks/usertold/_tools.json` when the server’s tool titles, descriptions, or schemas change. Omit repeated schema dialect links and use literal printable ranges in path patterns.

## Support

- Documentation: https://usertold.ai/docs/mcp
- Support: https://usertold.ai/support
- Issues with this plugin: https://github.com/usertold/claude-plugin/issues

## License

MIT
