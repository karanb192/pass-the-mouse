# What the helper can tell you

The [Mac helper](plugins/pass-the-mouse/skills/pass/scripts/relay.swift) sends one approved task through the English Skydive interface. App updates, localisation and permission changes can break it. This independent project has no access to an official task callback.

| Check | What it proves | What remains uncertain |
| --- | --- | --- |
| Claude Code and Codex installs | Both local test installs included the same helper, which passed preview and idle checks. | Live submission and cancellation from each client. |
| Grok manifest validation | The validator recognised the plugin and skill directory. | Installation, local script permissions and live execution. |
| [Activity tests](tests/check.swift) | The observer needs activity followed by three idle samples. | The app could become idle after an error or the observer could miss a short run. |
| [Invoice demo](examples/invoices.html) | The selected invoice downloads a text receipt with a matching code. | The caller must confirm the new file and its contents. |

## What stays on the screen

Skydive can [answer in text](https://help.openai.com/en/articles/20001745-using-skydive-on-mac-and-windows). The helper reads the input field to check the draft before sending. It does not capture answers, screenshots, speech or transcripts. Its status is never proof that the task succeeded.

To check this boundary, preview a question. Preview returns the brief without submitting it. In an approved session, compare what you see in Skydive with the returned JSON. If a reply is needed, share the relevant text yourself.

## What to do if interrupted

The target window is a request, not a sandbox. Stay present and use disposable data. If the local process exits, check Skydive directly and use Stop if needed. Inspect the target before considering a new handoff. Never assume a timeout cancelled an action.
