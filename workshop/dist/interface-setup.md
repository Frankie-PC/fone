# Interface Setup

Pick the one tool you'll drive the workshop with: `ws-agent` if you have a model API key, or a coding assistant you're already signed into.

## Purpose

You'll be running the same handful of `fone` commands all day, and you want one steady hand on the wheel. Choose now so you're not switching tools mid-task. Both paths touch the exact same repository, manifest, local URL, and signing keys — the only difference is what helps you type and inspect them. Reach for `ws-agent` if you have a model API key for the workspace; reach for your coding assistant (Cursor, Claude Code, or similar) if you've already got one open and signed in.

### Workspace agent versus coding assistant

`ws-agent` is a small agent that lives in this repository: give it a model API key and it can read your files and run the workshop's allowed commands for you, narrating what it does. A coding assistant is an outside tool you already trust -- your editor's assistant or a terminal one. Either way the commands underneath are identical; you're only choosing which assistant sits beside you while you run them.

## What you'll do

- Commit to one interface for the rest of the workshop.
- Get it ready to work: a model API key in place for `ws-agent`, or your coding assistant signed in.
- Prove it can reach the workspace before you rely on it for real work.

## Commands

### Coding Assistant

Take this path if your editor or terminal assistant is already installed and signed in. You stay in the driver's seat — keep the Codespace terminal in view so you can read every command before it runs. Start by confirming the CLI your assistant will be calling actually answers:

```shell
uv run fone version
```

If your assistant still needs a sign-in, finish that in its own UI now. Wherever your key lives, keep it there: don't paste API keys into Discord, the Agent Register, or any file in the repo.

### Workspace agent: `ws-agent`

Take this path to let the repository's own agent run the workshop for you. It needs one thing to wake up: a model API key. Which key depends on the model it's pointed at — an OpenAI model wants `OPENAI_API_KEY`, an Anthropic model wants `ANTHROPIC_API_KEY` — and `ws-agent` reads it from the project `.env` file or your shell environment. Put your key in the secret location the facilitator names for this event, never in a committed file.

```shell
# Set the key for the model ws-agent uses (e.g. OPENAI_API_KEY),
# in the facilitator-designated secret location — not a committed file.

# Then let ws-agent check its own setup end to end.
uv run ws-agent doctor
```

`doctor` walks the whole chain — config, model, key, tools — and tells you in plain terms whether the agent is ready. It's how you find a missing key now instead of three steps from now.

## Verify

- You've settled on exactly one interface to carry through the next pages.
- If you chose `ws-agent`: `uv run ws-agent doctor` ends with `status: ok`, and the secret line reads `present`, not `missing`.
- If you chose a coding assistant: it's signed in and can read files in the Codespace workspace.

## Next

[[generic-manifest|Simple Manifest]]
