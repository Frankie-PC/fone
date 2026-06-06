# Set Up Your Codespace

Open the workshop workspace in GitHub Codespaces, then prove the CLI is ready before you touch your agent.

## Purpose

Everything you build today happens inside a Codespace, so the whole room starts on the same branch, the same Python environment, and the same port-forwarding model — no "works on my machine" surprises. Get yours open and run a few checks now, and every later step can trust that your terminal is sound.

## What you'll do

- Open the facilitator's workspace in GitHub Codespaces.
- Land in a ready terminal on the workshop branch, with dependencies installed.
- Confirm the `fone` CLI runs and validates a workshop manifest.

## Commands

Start with the event workspace values:

- Repository: [TODO: workshop repository URL](TODO: workshop repository URL)
- Branch: `TODO: Codespace branch`
- Template/details: `TODO: Codespace template or creation details`

In GitHub, choose Code, then Codespaces, then create or open the Codespace for the facilitator's branch or template. Wait until setup finishes and the terminal prompt is ready.

Do not commit secrets, API keys, private keys, bearer tokens, wallet files, local credentials, personal credentials, or provider configuration files to the repository.

Now look around from inside the Codespace terminal. The first three commands tell you where you landed and which branch is active; the last two confirm the CLI is installed and that it can read and validate a real manifest end to end.

```shell
pwd
ls
git branch --show-current

uv run fone version
uv run fone manifest validate examples/workshop_ping/manifest.yaml --strict
```

The `examples/workshop_ping` example is separate from your attendee agent. It uses `http://127.0.0.1:8089` when that example is run directly; your attendee agent uses `http://127.0.0.1:8080`.

## Verify

- You have a terminal prompt inside the Codespace.
- `git branch --show-current` matches `TODO: Codespace branch` (or the facilitator's template instructions).
- `uv run fone version` prints `0.18.1` or newer.
- `uv run fone manifest validate ... --strict` exits cleanly with no errors.

That clean validation is the green light: your environment can load and check a P3394 manifest, which is exactly what you'll be writing your own version of next.

## Next

[[interface-setup|Interface Setup]]
