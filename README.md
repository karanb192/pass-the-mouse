# Claude Code, Codex and Grok write the code. Skydive takes the mouse.

**Pass the Mouse** lets a coding agent ask [ChatGPT Skydive](https://help.openai.com/en/articles/20001745-using-skydive-on-mac-and-windows) to try one task on your Mac. You approve the handoff. The coding agent checks the result in the target app.

**Experimental, macOS only.** Claude Code and Codex passed local installation and preview checks. Grok passed manifest validation only. A live handoff through the packaged plugin still needs testing. [Compatibility and limits](LIMITS.md)

**Does the agent get Skydive’s text reply?** No. The helper watches session activity. If Skydive answers a question on screen, you can read the answer and share it with the calling agent. For a task like downloading a receipt, the agent can check the file itself.

## Install from a checkout

Use a Mac with a working Skydive account, screen access and computer control configured. The agent needs a local shell with Swift and macOS Accessibility access. Check `swift --version` first. Use a disposable test environment and close private windows.

Run one pair of commands from the repository root.

**Claude Code** · [Plugin marketplaces](https://code.claude.com/docs/en/plugins/create-marketplace)

```sh
claude plugin marketplace add "$PWD" && claude plugin install pass-the-mouse@pass-the-mouse
```

**Codex CLI** · [Plugin packaging](https://developers.openai.com/plugins/build/plugins)

```sh
codex plugin marketplace add "$PWD" && codex plugin add pass-the-mouse@pass-the-mouse
```

For another [Agent Skills](https://agentskills.io/specification) client with local script access, load the entire [pass folder](plugins/pass-the-mouse/skills/pass), including its script. No MCP server is required. A cloud chat without access to the Mac cannot use this helper.

## Try the offline demo

1. Start Skydive in text mode. Leave it idle with no draft.
2. Open [Invoice Desk](examples/invoices.html) from your checkout in a browser. It uses sample data and saves a small text file. Keep that tab visible.
3. Ask your coding agent to use Pass the Mouse to get the receipt for sample invoice 104, then check what was downloaded.
4. Review the exact task in the Mac confirmation. Cancel if the target or instructions look wrong. Only you should choose **Send once**.
5. Check for a fresh `receipt-104-*.txt` with the right invoice number and a paid amount of USD 42.00. The filename suffix should match the demo code inside the receipt.

To inspect the [sample task](examples/task.json) without submitting anything, run these commands from the repo root.

```sh
helper=plugins/pass-the-mouse/skills/pass/scripts/relay.swift
swift "$helper" preview < examples/task.json
swift "$helper" doctor
```

## What the helper does

| Mode | Behaviour |
| --- | --- |
| `preview` | Validates five JSON strings on standard input and prints the proposed brief. No UI interaction. |
| `doctor` | Checks Accessibility, the running app, the Session menu and any visible draft. No submission. |
| `run` | Requests approval, checks for a busy session or existing draft, fills the editor, verifies its contents and keyboard focus, and sends Return once. |

The [Swift helper](plugins/pass-the-mouse/skills/pass/scripts/relay.swift) returns one JSON object with a run ID. It watches Skydive's Session menu for activity and a return to idle. Even `idle_after_activity` leaves `verified` false. The calling agent needs independent evidence from the target or a human review. A run ID only identifies this invocation.

## Limits and recovery

- A target in a prompt cannot confine Skydive to one window. It can see and control the desktop and uses your account allowance. Stay present and use **Stop** in Skydive if needed.
- Use test data. Avoid credentials, destructive actions, payments and messages. The helper validates structure and length but cannot judge whether text is safe. The caller sees the brief.
- One cooperating process at a time per Mac user. The lock does not prevent manual interaction. Keep the mouse and keyboard free during a run.
- A failure can leave an unsent draft. If activity is unclear after 10 seconds, or the session has not settled after 120 seconds, inspect Skydive and the target app. A timeout, an interrupted process or a cleared draft does not prove cancellation. Never resubmit blindly.
- No task database reads, clipboard replacement or background service. The helper uses macOS Accessibility and process-directed keyboard events.

## Development

Run `bash tests/check.sh` on macOS with Swift and Python 3. It checks the manifests, request validation, approval sequence and activity detection without sending a task. Live compatibility requires a separate supervised run.

[Contributing](CONTRIBUTING.md) · [Report a security issue](SECURITY.md) · [MIT license](LICENSE)
