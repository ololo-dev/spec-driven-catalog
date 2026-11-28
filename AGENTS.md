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
- It listens on port 4010, or on `$PORT` when that is set.
- Every refusal is JSON with the reason in words: `{"error": "..."}`.
- Specify first, with the framework you picked, in the folders it uses.
  Then build from the specification, and keep the specification true.
- Do not run git: the session commits this folder for you.

## Commands

Replace these three lines with the commands of your stack. The session
reads them: it starts the catalog with `run:` when nothing answers on the
port, and measures the tests with the other two.

run:
test:
coverage:
