# Simple Manifest

Write the public manifest that lets the room discover your agent, then validate it before you go any further.

## Purpose

Your agent needs a public face before anyone in the room can find it. That face is the manifest — the document a peer reads to learn how to reach you, what you can do, and whose signature to trust. Here you fill in the two values that have to be yours alone, let the wizard write the rest, and validate the result before you move on to keys.

What the wizard writes around your two values is a working setup: one OpenAPI channel, a local URL, federated signing, JWKS publication, and the relationships and capabilities pairing depends on. Leave those defaults alone for now — every page after this one assumes they stay exactly as generated.

### Manifest and OpenAPI channel

The manifest is the contract a peer reads to decide how to call you. A channel answers one question -- "how do I reach this agent, and over what?" Yours speaks plain HTTP, the way a website does, so any peer can call it without knowing how you built it. That channel carries an `id`, and you'll meet it again and again today: it names your signing key, it's the audience peers address, and it identifies you in the Agent Register. Its address starts as `http://127.0.0.1:8080/` -- reachable only from your own machine -- and you rewrite it to a public HTTPS URL once your agent is exposed.

### Service principal

When a call arrives, your agent has to answer "who is this?" before it decides what they're allowed to do. The service principal is that answer -- a three-part label of `person`, `org`, and `role`. For the workshop, `person` is your alias, `org` is `workshop`, and `role` is `operator`. Your partner will type your `person` value into their relationship rule when you pair, so pick something you can spell out loud.

## What you'll do

- Claim the two values that have to be yours alone: your Agent Name (Person) and your agent slug.
- Watch the wizard fill in the channel, security, relationship, and capability defaults around them.
- Save your manifest as `manifests/<agent-slug>.yaml`.
- Confirm it passes strict validation, so you reach the keys step on a clean foundation.
- Load the saved manifest as the active context and start its local manifest and JWKS endpoints.

## Commands

The form below is your command surface. Fill in the two identity fields and it writes a complete manifest underneath — the parts that must differ between attendees come from you, and everything pairing needs comes filled in.

### Workshop identity

These values make your manifest recognizable in the Agent Register and keep later commands stable.

Agent Name (Person)
: your-alias

Use the exact person value partners will match in their relationship rule.

Agent slug
: your-alias-agent

Lowercase letters, numbers, and hyphens only. The OpenAPI channel id will be `<agent-slug>/v1`.

### Generated workshop defaults

One OpenAPI channel at `http://127.0.0.1:8080/`, federated inbound verification, outbound `private_key_jwt` signing, JWKS publication, the `workshop` org and `operator` role, peer and client relationship rules, and the `workshop_intro`, `conversation_turn`, `capability_exchange`, and `session_management` capabilities you'll lean on when you pair. These are tuned for the lab — you don't need to touch any of them today.

### Generated YAML

Save this file as `manifests/your-alias-agent.yaml`. The next page uses the generated channel id `your-alias-agent/v1`.

### Text-only fallback

If you are following the markdown mirror or cannot use the browser form, set `person` and `slug` in this command and run it from the repository root. It creates the same workshop manifest from the checked-in example and writes it under `./manifests`.

```shell
mkdir -p manifests
uv run python - <<'PY'
from pathlib import Path

person = "your-alias"
slug = "your-alias-agent"

text = Path("examples/workshop_agent/manifest.yaml").read_text()
text = text.replace('id: "workshop-agent/v1"', f'id: "{slug}/v1"')
text = text.replace('person: "your-alias"', f'person: "{person}"')
text = text.replace(
    'description: "Workshop OpenAPI agent for a short deterministic pairing conversation."',
    f'description: "{person} workshop OpenAPI agent for a short deterministic pairing conversation."',
)
text = text.replace(
    'name: "workshop_agent_openapi_adapter"',
    f'name: "{slug.replace("-", "_")}_openapi_adapter"',
)
Path(f"manifests/{slug}.yaml").write_text(text)
PY
```

With the file saved, validate it. Strict mode treats every warning as a failure, so a clean exit here means nothing is waiting to trip you up on the keys or exposure steps.

```shell
# Validate the saved manifest file.
mkdir -p manifests
uv run fone manifest validate manifests/your-alias-agent.yaml --strict
```

After validation passes, make your manifest the active one and start the attendee conversation agent on it. Loading sets your manifest as the active context so later commands don't need the path again; the runner publishes your manifest and JWKS endpoints and also answers the small deterministic conversation capability your partner will call during pairing. Keep this serving terminal running when you move on.

```shell
# Load the attendee manifest as the active manifest.
uv run fone manifest load manifests/<agent-slug>.yaml -y

# Bring up the local callable attendee conversation agent.
uv run python -m examples.workshop_agent.agent --manifest manifests/<agent-slug>.yaml --host 127.0.0.1 --port 8080
```

Touch only your Agent Name (Person) and agent slug here. Leave the channel address local; the exposure step rewrites it to your public Codespaces or tunnel URL when the time comes.

Local-only URLs such as `http://127.0.0.1:8080` are not secrets, but do not put them in Discord or the Agent Register: they only point back to your own machine and are not usable by other attendees. Share the public HTTPS tunnel URL only when the guide asks for it.

## Verify

- The manifest file is saved under `./manifests`, for example `manifests/<agent-slug>.yaml`.
- `uv run fone manifest validate manifests/<agent-slug>.yaml --strict` exits successfully.
- `uv run fone manifest load manifests/<agent-slug>.yaml -y` makes this manifest the active context.
- The attendee conversation agent is running on `http://127.0.0.1:8080` for the active manifest.
- The OpenAPI channel scope is still `http://127.0.0.1:8080/`.
- You have written down the manifest OpenAPI channel id as `<attendee-channel-id>` for the next page.
- Your service principal uses Agent Name (Person) as `person`, fixed org `workshop`, and fixed role `operator`.
- The generated capabilities include `conversation_turn`, `capability_exchange`, and `session_management`.
- This local endpoint is backed by the callable workshop handler, not just discovery endpoints.

## Next

[[authentication-setup|Authentication Setup]]
