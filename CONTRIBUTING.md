# Testing and releasing the Claude plugin

Use the repository root on the development branch for development. It contains the marketplace manifest and the mock interview suite. Install from this repository in Claude Code with `/plugin install usertold --marketplace usertold/claude-plugin`.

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

## Publish the verified tree to main

The directory follows main. Keep the tests and packaging script on development. The marketplace manifest stays in both branches for direct installs. The release tree is built from committed files via a temporary index and does not change your checkout.

Fetch origin/main and origin/development, confirm the verified tree matches the build from origin/development, and review its diff against origin/main. Create a release commit with that exact tree on top of origin/main. Include the development SHA in the commit message. Push to a new release branch and open a PR against main. Verify the merged tree matches the tested one before checking the scanned commit, review result and live version in the Claude directory portal. Local validation covers a subset of its checks.
