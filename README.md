# Catalog of goods - a spec-driven starter

The starting point of the ololo project "Spec-driven catalog": a shop's
catalog built in up to seven features, each specified before it is built.
There is no application code here - the stack is the player's choice - only
the goods, the ground rules (AGENTS.md) and four spec-driven development
frameworks ready to unpack for Claude Code.

    sh pick.sh <speckit|openspec|bmad|gsd>

unpacks one of them in a second, offline. Pick once; the session is played
with one framework.

## The four frameworks

| name | framework | what a feature's specification is |
| --- | --- | --- |
| `speckit` | [Spec Kit](https://github.com/github/spec-kit) 1.4.5 | `specs/<nnn>-<name>/spec.md`, then `plan.md` and `tasks.md` |
| `openspec` | [OpenSpec](https://github.com/Fission-AI/OpenSpec) 2.2.0 | a change under `openspec/changes/<name>/`: proposal, delta specs, tasks |
| `bmad` | [BMAD Method](https://github.com/bmad-code-org/BMAD-METHOD) 6.12.4 | a PRD, an architecture and stories under `_bmad-output/` |
| `gsd` | [GSD Core](https://github.com/open-gsd/gsd-core) 1.23.0 | requirements, a roadmap and phase plans under `.planning/` |

frameworks/README.md says how to start each one and what it needs on the
machine. frameworks/NOTICE.md names their licenses.

## The goods

`data/goods.json`: 24 goods in four categories, each with an id, a name, a
category, a price in cents, a stock count and a description. Three are out
of stock on purpose.
