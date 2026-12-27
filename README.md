# Embo

Run a team of AI agents in Rex. On Apple Silicon, install Embo with Homebrew:

```sh
brew install sbsto/tap/embo
```

If Homebrew reports an untrusted tap, review the [formula](Formula/embo.rb).
If you trust it, run `brew trust --formula sbsto/tap/embo` and retry the install.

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

On Apple Silicon or Linux x64 with glibc:

```sh
mise use -g github:sbsto/homebrew-tap@latest
embo --help
```

On Linux, `embo serve` runs the hub in the foreground. The Mac setup commands
and bundled Rex interface are for Apple Silicon.

## Updates

Between agent turns, use `brew upgrade sbsto/tap/embo` or
`mise upgrade github:sbsto/homebrew-tap`, then reopen Embo.
