# Embo

Run a team of AI agents in Rex. Homebrew and mise support Apple Silicon and
Intel Macs, plus Linux on x86-64 and ARM64. The package manager selects the
matching build.

## Homebrew

```sh
brew install sbsto/tap/embo
```

If Homebrew reports an untrusted tap, review the [formula](Formula/embo.rb).
If you trust it, run `brew trust --formula sbsto/tap/embo` and retry the install.

## Mac setup

Install [Rex](https://www.superlogical.com/rex/) with its CLI and sign in to
OpenCode, Codex or agy. Open a local Rex terminal in your project and run:

```sh
embo init
```

Choose a client and model. Embo starts a local hub and opens your chat.
Run `embo` to return, or `embo hub` to see which hub you are using.
Agents can run commands and edit files with your account's permissions.
Use a project and AI provider you trust.

To connect to an existing hub on a trusted, paired Rex host, use
`embo connect HOST` instead of `embo init`.

## mise

On Mac or Linux:

```sh
mise use -g github:sbsto/homebrew-tap@latest
embo --help
```

## Linux setup

Run `embo serve` in the foreground. From a second terminal, run `embo agents`.
The Mac setup commands and bundled Rex interface are macOS features.

## Manual downloads

Choose the archive and matching `.sha256` file from the same
[release](https://github.com/sbsto/homebrew-tap/releases/latest).

| Platform | Archive |
| --- | --- |
| Mac, Apple Silicon | `embo-darwin-arm64.tar.gz` |
| Mac, Intel | `embo-darwin-amd64.tar.gz` |
| Linux, x86-64 | `embo-linux-amd64.tar.gz` |
| Linux, ARM64 | `embo-linux-arm64.tar.gz` |

Verify the checksum before extracting. The Mac archives include `install-mac.sh`.

## Updates

Between agent turns, use `brew upgrade sbsto/tap/embo` or
`mise upgrade github:sbsto/homebrew-tap`, then reopen Embo.
