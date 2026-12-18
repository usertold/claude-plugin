# Testing and releasing the Claude plugin

Use the repository root on main for development. It contains the marketplace manifest and the mock interview suite. Install from this repository in Claude Code with `/plugin install usertold --marketplace usertold/claude-plugin`.

## Verify the exact release files

Bump the plugin version and commit the source changes first. From a clean checkout, build the release tree, validate its contents, then add mock cases only to the temporary copy. Use the same commit for the release and the tests.

```sh
source_commit=$(git rev-parse HEAD)
tree=$(scripts/directory-tree.sh "$source_commit")
git ls-tree -r --name-only "$tree"
work=$(mktemp -d)
mkdir "$work/usertold"
git archive "$tree" | tar -xf - -C "$work/usertold"
claude plugin validate "$work/usertold" --profile directory
git archive "$source_commit" evals | tar -xf - -C "$work/usertold"
claude plugin eval "$work/usertold" --no-publish --runs 1 --ablation none
```

Keep reports local. For a comparison run with the default baseline and three trials, omit the runs and ablation flags. Refresh the mocked tool schemas and answers when the model-visible surface changes. Exercise each new action in an allowed case and in a case where it must stay unused.

## Publish from the directory branch

The Claude directory tracks the root of `directory`. The branch contains the runtime, license and user documentation. The build script reads committed files via a temporary index and does not change your checkout. Review the diff against the last release and confirm the verified tree matches main before pushing. Use a fast-forward push so a concurrent release is never overwritten.

```sh
git fetch origin main directory
test "$(scripts/directory-tree.sh origin/main)" = "$tree" &&
  git diff --stat origin/directory "$tree"
```

After reviewing and confirming the tree, publish it with the source commit in the release log.

```sh
test "$(scripts/directory-tree.sh origin/main)" = "$tree" &&
  release=$(git commit-tree "$tree" -p origin/directory -m "Release plugin from $(git rev-parse origin/main)") &&
  git push origin "${release}:refs/heads/directory"
```

Confirm the scanned commit, review result and live version in the Claude directory portal. Local validation covers a subset of its checks.
