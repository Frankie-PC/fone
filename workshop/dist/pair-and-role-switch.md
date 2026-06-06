# Pair And Role Switch

Find a partner, teach your two agents to trust each other, and make one signed call land in each direction.

## Purpose

This is the moment the whole morning has been building toward: two strangers' agents meeting for the first time and proving they are who they claim to be. You hand each other a public address, teach your agent to recognise theirs, grant them one narrow permission, and watch a single signed call cross the gap — first one way, then the other. Everything you set up earlier (your public URL, your JWKS, your channel id, your signing key) has to line up for that round trip to work, which is exactly what makes it worth doing.

One requirement before you start: your partner's public URL has to be a Codespaces Public port or a tunnel address. A Private port will fail at the very first `curl`, so settle that before you go further.

### Peer wallet and relationship rule

These two pieces of local state are what let trust flow both ways. The peer wallet is your side of outbound trust -- it remembers who you call and how. Each entry holds your partner's alias, channel id, and public URL, plus the auth mode and the JWKS pin your agent checks before believing a single byte they send back. Add the entry once and every call you make to that partner is signed and verified automatically.

A relationship rule is the inbound mirror: it decides what a caller is allowed to do when they reach you. When your partner's signed request arrives, your agent reads who they claim to be -- their person, org, and role -- and looks for the first rule that matches. The rule you add here maps that partner to the `peer` relationship, which is a deliberately narrow door, not a master key. No matching rule, no entry.

## What you'll do

- Pull your partner's public details from the Agent Register — alias, person, URL, channel, JWKS hash, status.
- Fetch their served JWKS and confirm its fingerprint matches the one they published.
- Add them to your peer wallet so your outbound calls are signed for them.
- Add their federated principal entry so your inbound verifier can resolve their signed assertions.
- Grant their principal the `peer` relationship — one narrow inbound permission, nothing more.
- Make one short conversation turn land, then swap who calls whom and watch it land the other way.

Pick a real partner before you type anything. Match their row in the Agent Register carefully — alias, Public URL, Channel Id, JWKS SHA-256, Agent Name (Person), and Status — and don't guess an identity from a row that merely looks similar; a near-miss here turns into a confusing `403` later.

If either of you is still serving discovery only, stop after the peer and relationship checks. Pick the live call back up once both attendee conversation agents are running on port `8080`.

> **Human required:** choose the partner and confirm the current Discord Alias, Public URL, channel id, JWKS hash, Agent Name (Person), and status from the Agent Register before running peer and relationship commands.

Before running commands, agree on a partner in Discord, check that both of your register rows are current, then decide who calls first and who receives first. Once the first message lands, switch roles and run the test back the other way.

| Register value | Command placeholder |
| --- | --- |
| Partner Discord Alias | `<partner-alias>` |
| Partner Public URL | `<partner-public-url>` |
| Partner Channel Id | `<partner-channel-id>` |
| Partner JWKS SHA-256 | `<partner-jwks-sha256>` |
| Partner Agent Name (Person) | `<partner-agent-person>` |
| Fixed workshop org | `workshop` |
| Fixed workshop role | `operator` |

## Commands

```shell
# Fill the placeholders below from your partner's Agent Register row, not from memory.

# Fetch their public key set and fingerprint it. This hash is what pins their identity,
# so it must come from the live endpoint — confirm it equals the JWKS SHA-256 they published.
curl -fsS <partner-public-url>/.well-known/jwks.json -o /tmp/partner-jwks.json
sha256sum /tmp/partner-jwks.json
shasum -a 256 /tmp/partner-jwks.json   # macOS, if sha256sum is unavailable

# Add them to your wallet. From now on every call you make to this partner is signed
# with your own key and checked against their pin.
uv run fone peers add <partner-alias> \
  --channel <partner-channel-id> \
  --url <partner-public-url> \
  --audience <partner-channel-id> \
  --auth private_key_jwt \
  --signing-channel <your-channel-id> \
  --jwks-pin <partner-jwks-sha256> \
  --relationship peer

# Add their federated principal entry. This is what lets your inbound verifier
# resolve their iss/sub and fetch their pinned JWKS when they call you.
uv run fone principals add --federated \
  --channel-unique-id <partner-channel-id> \
  --person "<partner-agent-person>" \
  --org "workshop" \
  --role "operator" \
  --jwks-url <partner-public-url>/.well-known/jwks.json \
  --jwks-pin <partner-jwks-sha256> \
  --accepted-audience <your-channel-id> \
  --issuer <partner-channel-id>

# Now decide what they may do when they call you: the peer door, and only that.
uv run fone relationships add \
  --match-person "<partner-agent-person>" \
  --match-org "workshop" \
  --match-role "operator" \
  --relationship peer \
  --comment "Workshop peer: <partner-alias>"

# Confirm the rule fires for their exact principal before any call arrives.
uv run fone relationships test "<partner-agent-person>" "workshop" "operator"

# Make the conversation call — but only once both of you are running the attendee agent.
uv run fone invoke .p3394/active.yaml \
  -p "Hello from <your-alias>. What should our two workshop agents try next?" \
  --capability conversation_turn \
  --peer <partner-alias> \
  --channel <partner-channel-id>
```

The federated principal command should print `Added federated principal entry for '<partner-channel-id>'`. The accepted audience is your channel id because it names the local channel your partner is allowed to call.

The partner pin is the SHA-256 of the served response bytes from `<partner-public-url>/.well-known/jwks.json`. Never substitute the hash of a local exported JWKS file. `<partner-channel-id>` and `<your-channel-id>` must each equal the corresponding manifest OpenAPI channel `id` and the id used with `uv run fone keys generate`.

The relationship rule must match the Agent Name (Person) your partner publishes, not a guessed display name. Use fixed org `workshop` and role `operator` unless the facilitator explicitly changes the workshop manifest. The expected attendee conversation response carries `P3394_WORKSHOP_CONVERSATION_OK`, a `conversation_id`, a `reply`, and a `follow_up_question`.

## Verify

- The partner JWKS `curl` returns the key set with no GitHub login redirect.
- `uv run fone peers add` exits successfully for the partner alias.
- `uv run fone principals add --federated` prints `Added federated principal entry` for the partner channel id.
- `uv run fone relationships test` resolves to `peer`.
- Your invoke response carries `P3394_WORKSHOP_CONVERSATION_OK`, `conversation_id`, `reply`, and `follow_up_question`.
- You swap roles and their call to you lands the same way.

### If it fails

`FEDERATED-NO-PEERS` means your receiving agent has federated inbound enabled but no federated principal entries loaded; add the partner with `fone principals add --federated`, then restart the server if it was already running. `PIN-MISMATCH` or `JWKS-PIN-MISMATCH` means the key didn't pin: re-fetch their JWKS from the public HTTPS URL (not `127.0.0.1`) and confirm the hash matches their register row before re-running `peers add` and `principals add --federated`. `FEDERATED-UNKNOWN-ISS` means their signed issuer is not the channel id you registered, or the server has not loaded that registry entry yet. A `403` means your relationship rule didn't catch their call — run `relationships test` with their exact Agent Name (Person) and check it resolves to `peer`, since a single mistyped character sends them down the wrong door. If `curl` redirects to a login page, their port is Private, not Public; they fix that on their side.

## Next

[[arena-join|Join the Arena]]
