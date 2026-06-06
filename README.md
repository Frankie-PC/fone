# agent-fone

## Introduction

**Unofficial P3394 interoperability prototype** — this repository contains an
individual, experimental Python package and CLI for exploring agent-to-agent
interoperability patterns in the context of the IEEE P3394
standards-development effort.

This project is not an IEEE, IEEE SA, Artificial Intelligence Standards
Committee, or Working Group product. It is not a canonical or reference
implementation, does not provide an official interpretation of any IEEE draft
or standard, and should not be used as evidence of conformance.

The implementation reflects the maintainers’ current, non-authoritative
understanding of selected concepts under discussion in draft work, which may
change through the IEEE consensus process. This repository does not reproduce
or distribute IEEE draft-standard text or other controlled IEEE materials.
Terms, APIs, examples, and tests are provided solely for experimentation,
interoperability exploration, and implementation feedback.

The package includes Python APIs, a CLI, transport-adapter experiments,
example agents, and a project-local test harness. Two illustrative agents
(`finance-analyst` and `supplier-researcher`) are included to exercise sample
workflows. Test results describe only this prototype’s behavior against its
own test cases; they do not establish IEEE conformance. Feedback from
workshops or demonstrations is welcome as implementation feedback and should
be submitted through the applicable IEEE standards-development process if it
is intended for consideration in the draft.

## Prototype Harness Results

Both exemplars pass this repository's Phase 9 self-check harness against the
draft Level 2 ("Standard") profile. These reports describe this prototype's
behavior only; they are not IEEE conformance evidence. Reports generated
post-release by the orchestrator will be available at:

- `docs/conformance/finance-analyst-report.json`
- `docs/conformance/supplier-researcher-report.json`

## Install

**From PyPI** (documented; PyPI publish is operator-mediated for the 0.x series):

```bash
pip install p3394
```

**From source** (recommended for development):

```bash
git clone https://github.com/graysky-ai/agent-fone.git
cd agent-fone
uv sync
uv run fone version
```

## Quickstart

See [docs/quickstart.md](docs/quickstart.md) — estimated 5 minutes on a clean
machine with a warm package cache.

## CLI verbs

```
fone manifest validate <path>        Validate a manifest file.
fone serve <manifest> [--openapi]    Run an agent (CLI or HTTP).
fone invoke <manifest> -p PROMPT     Invoke an agent locally.
fone invoke <manifest> --target URL  Invoke a remote agent.
fone openapi emit <manifest>         Emit an OpenAPI 3.1 document.
fone openapi serve <manifest>        Alias for serve --openapi.
fone conform --target <url|path>     Run the prototype self-check harness.
fone version                         Print the package version.
```

Full reference: [docs/cli-reference.md](docs/cli-reference.md).

## License

BSD-3-Clause.  See [LICENSE](LICENSE).

## Contributions

This repository is not currently seeking external contributions. For people
interested in being involved in the P3394 standard itself, see the IEEE
standards project page:
<https://standards.ieee.org/ieee/3394/11377/>.

Maintainer development notes are in [CONTRIBUTING.md](CONTRIBUTING.md).

## Authors

Shannon Gray
