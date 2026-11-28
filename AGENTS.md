# Catalog of goods

A shop's catalog, built one feature at a time and specification first:
every feature is specified before it is built. The session hands out the
features; this folder is where they land.

## What is here

- `data/goods.json` - the 24 goods of the shop. The catalog's only source
  of goods; prices are in cents.
- `pick.sh` and `frameworks/` - four spec-driven development frameworks,
  packed. Pick one before the first specification:
  `sh pick.sh <speckit|openspec|bmad|gsd>`. README.md says what each is.
- No application code. The stack is yours.

## What is fixed

- The catalog is one HTTP server: a JSON API under `/api` and the page a
  visitor sees at `/`.
- It listens on the port `$PORT` names. That is 4010; if 4010 is taken on
  your machine, write another on the `port:` line below.
- Every refusal is JSON with the reason in words: `{"error": "..."}`.
- Specify first, with the framework you picked, in the folders it uses.
  Then build from the specification, and keep the specification true.
- Do not run git: the session commits this folder for you.

## Spec-driven development

Which framework this project is specified with, for whoever opens the
folder next. `pick.sh` fills in the first two lines; the third is yours:
one line on the path a feature takes from a request to code - which
commands in which order, and which document has the last word.

sdd:
specs:
sdd-flow:

## Commands

Fill these in with the commands of your stack. The session reads them:
it starts the catalog with `run:` (and `PORT` set) when nothing answers on
the port, and measures the tests with the other two.

run:
test:
coverage:
port: 4010
