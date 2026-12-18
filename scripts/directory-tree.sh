#!/bin/sh
# Produce a Git tree from committed runtime files only. No checkout or push.
set -eu
cd "$(git rev-parse --show-toplevel)"
source_commit=$(git rev-parse --verify "${1:-HEAD}^{commit}")
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export GIT_INDEX_FILE="$scratch/index"
git read-tree --empty
git ls-tree -rz "$source_commit" -- .claude-plugin/plugin.json .claude-plugin/icon.png .claude-plugin/marketplace.json .mcp.json LICENSE README.md commands skills > "$scratch/files"
git update-index -z --index-info < "$scratch/files"
git write-tree
