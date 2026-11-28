#!/bin/sh
# Unpacks one spec-driven framework into this folder, set up for Claude Code.
#
#   sh pick.sh <speckit|openspec|bmad|gsd>
#
# Works offline and takes a second. The framework's own files are added to
# .gitignore: they are tooling, not your work. What you write with it is not.
set -e
cd "$(dirname "$0")"
name=$1
case "$name" in
  speckit|openspec|bmad|gsd) ;;
  *) echo "usage: sh pick.sh <speckit|openspec|bmad|gsd>   (README.md says what each one is)"; exit 1 ;;
esac
picked=$(sed -n 's/^sdd: *//p' AGENTS.md | head -n 1)
if [ -n "$picked" ]; then
  echo "already picked: $picked. One framework for the whole session."
  exit 1
fi
tar -xzf "frameworks/$name.tar.gz"
printf '\n' >> .gitignore
cat "frameworks/$name.ignore" >> .gitignore
printf '\nsdd: %s\n' "$name" >> AGENTS.md
echo "$name is unpacked. If Claude Code does not list its skills yet, restart it in this folder."
sed -n "/^## $name\$/,/^## /p" frameworks/README.md | grep -v "^## "
