# vvchistyakov/tap

This repository is a personal [Homebrew](https://brew.sh) tap. It contains formulae for command-line tools.

## Formulae

| Formula | Description | Platform |
|---|---|---|
| `claude-agent-acp` | [ACP adapter for the Claude Agent SDK](https://github.com/agentclientprotocol/claude-agent-acp) | macOS, Apple silicon |

## Install a formula

1. Install Homebrew.
2. Run this command:

   ```sh
   brew install vvchistyakov/tap/claude-agent-acp
   ```

3. Make sure that the installation is correct:

   ```sh
   claude-agent-acp --version
   ```

Use the full name of the formula. Homebrew then adds the tap and trusts the formula automatically.

**Note:** The `claude-agent-acp` package includes its own `claude` program. The formula does not add this program to your `PATH`. Thus, it does not change your installation of Claude Code.

## Update a formula

```sh
brew update
brew upgrade claude-agent-acp
```

## Remove a formula

1. Remove the formula:

   ```sh
   brew uninstall claude-agent-acp
   ```

2. If you do not use other formulae from this tap, remove the tap:

   ```sh
   brew untap vvchistyakov/tap
   ```

## New versions

A GitHub Actions workflow looks for new versions every 6 hours. When it finds a new version, it opens a pull request. A second workflow installs the formula and does a test. The owner of the repository then merges the pull request.

## Report a problem

If a formula does not install, open an [issue](https://github.com/vvchistyakov/homebrew-tap/issues). Include the full output of the command.

If the program installs but does not operate correctly, report the problem to the developers of the program.

## License

The files in this repository have the [MIT License](LICENSE). Each program has its own license.
<!-- test -->
