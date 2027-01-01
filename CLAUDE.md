# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal Homebrew tap (`vvchistyakov/tap`) for any formulae its owner needs. The first one, `claude-agent-acp`, installs the prebuilt macOS arm64 archive from the upstream GitHub releases; nothing is built from source.

## Commands

```sh
brew style Formula/<name>.rb                         # lint a working tree file

# These resolve the formula by name, so they use the tapped copy
# (`$(brew --repository vvchistyakov/tap)`), not this working tree:
brew tap vvchistyakov/tap                            # once; clones from GitHub
brew trust --tap vvchistyakov/tap                    # once; Homebrew does not load untrusted taps
brew audit --strict --online vvchistyakov/tap/<name>
brew livecheck vvchistyakov/tap/<name>
brew install vvchistyakov/tap/<name>
brew test vvchistyakov/tap/<name>                    # needs the formula installed

gh workflow run update.yml                           # look for new versions now
```

## Version bumps

`.github/workflows/update.yml` runs every 6 hours: `brew livecheck` finds outdated formulae, `brew bump-formula-pr --write-only` edits them, and `gh` opens one pull request per formula from `bump/<name>/<version>`. Merging is manual. The workflow has no per-formula configuration, so a new formula only needs a working `livecheck` block.

- Do not add a `version` line when the version can be read from `url`: `brew audit --strict` rejects it and `bump-formula-pr` fails.
- `bump-formula-pr` updates a single `url`/`sha256` pair. A formula with separate archives per architecture needs its own bump logic.
- A failed bump is only a warning, because upstream may attach archives some time after the release. The next run retries.
- A closed pull request means "skip this version"; a newer version closes the older open pull request.
- Pull requests opened with `GITHUB_TOKEN` do not start CI, so `update.yml` dispatches `test.yml` on the branch. GitHub does not attach that run to the pull request, so the `report` job publishes the result as a commit status named `test`, the check that `main` requires. The separate `pull_request` run of a bot pull request stays in `action_required`; ignore it.
- The repository setting "Allow GitHub Actions to create and approve pull requests" must be on.

`.github/workflows/test.yml` lints, audits, installs and tests every formula on an Apple silicon runner.

## claude-agent-acp

The archive contains the adapter and a bundled `claude` binary. Both must stay together in `libexec`, and only `claude-agent-acp` is symlinked into `bin`, so the bundled `claude` does not clash with the user's own Claude Code.
