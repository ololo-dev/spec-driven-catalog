#!/bin/sh
# Rebuilds the four archives from the frameworks' own installers.
# Needs network, uv and node. Run from the repository root: sh frameworks/build.sh
#
# Each installer runs in an empty folder named "catalog" (some write the
# folder's name into their config) with a scratch HOME (some write defaults
# into the home folder).
set -e
out=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
home=$work/home
mkdir -p "$home"
install() {
  name=$1
  shift
  mkdir -p "$work/$name/catalog"
  (cd "$work/$name/catalog" && "$@")
  (cd "$work/$name/catalog" && COPYFILE_DISABLE=1 tar --no-xattrs --uid 0 --gid 0 --uname "" --gname "" -czhf "$out/$name.tar.gz" .)
}
install speckit uvx --from git+https://github.com/github/spec-kit.git@v1.4.5 specify init --here --force --non-interactive --integration claude --script sh --ignore-agent-tools
install openspec npx -y @fission-ai/openspec@2.2.0 init --tools claude --no-animation --no-copilot-cloud --scope project .
install bmad env HOME="$home" npx -y bmad-method@6.12.4 install --directory . --modules bmm --tools claude-code --yes --user-name Player
install gsd env HOME="$home" npx -y @opengsd/gsd-core@1.23.0 --claude --local --relative-includes --portable-hooks --profile=standard
rm -rf "$work"
ls -l "$out"/*.tar.gz
