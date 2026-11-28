# The four frameworks

Each is packed as its installer left it for Claude Code, at the version
named in NOTICE.md. `sh pick.sh <name>` unpacks one. If Claude Code was
already running and does not list the new skills, restart it.

A session gives a feature a few minutes for its specification. Every one of
these frameworks can spend an hour on a feature if you let it: choosing how
much of its ceremony a feature of this size deserves is part of the game.

## speckit

Spec Kit keeps one folder per feature under `specs/`. Skills, in the order
they are meant to run: `/speckit-constitution` once (the project's
principles, in `.specify/memory/constitution.md`), then per feature
`/speckit-specify` (writes `spec.md`: what and why), `/speckit-clarify`
(optional), `/speckit-plan` (`plan.md`: how), `/speckit-tasks` (`tasks.md`)
and `/speckit-implement`. Needs: sh and git.

## openspec

OpenSpec treats every piece of work as a change to the specifications in
force. `/openspec-propose "<the feature>"` writes a change under
`openspec/changes/<name>/`: a proposal, the requirements it adds or
modifies (each with scenarios), and tasks. `/openspec-apply-change` builds
it, `/openspec-archive-change` folds it into `openspec/specs/`. Needs: the
`openspec` command for validating and archiving -
`npm install -g @fission-ai/openspec@2.2.0`.

## bmad

BMAD plays a team of roles. For a product that grows feature by feature:
`/bmad-prd` (requirements), `/bmad-architecture`, then
`/bmad-create-epics-and-stories` and `/bmad-build` per story;
`/bmad-spec` writes the specification of a single change, and
`/bmad-help` says what to do next. What it writes lands under
`_bmad-output/`. Needs: python3 for its scripts.

## gsd

GSD plans in phases. `/gsd-new-project` writes `.planning/PROJECT.md`,
`REQUIREMENTS.md` and `ROADMAP.md`; per phase `/gsd-discuss-phase`,
`/gsd-plan-phase`, `/gsd-execute-phase` and `/gsd-verify-work`;
`/gsd-quick` for a small change. It also installs hooks into
`.claude/settings.local.json` that guard edits and watch the context
window. Needs: node.
