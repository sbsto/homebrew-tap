# Inko

Run a team of AI agents in Rex. Homebrew and mise support Apple Silicon and
Intel Macs, plus Linux on x86-64 and ARM64. The package manager selects the
matching build.

## Moving from Embo

Wait for active turns to finish. On Homebrew, run `brew unlink sbsto/tap/embo`
before installing Inko. The old formula stays available at v0.2.4. To roll
back, unlink Inko and run `brew link sbsto/tap/embo`.

For mise configurations with explicit asset names, change the `embo-` prefix
to `inko-` and set `bin = "inko"` before upgrading. Earlier releases remain
available by version. The new archives include an `embo` compatibility link.

On a configured Mac, reopen with `inko` to reuse your selected hub. Existing
state in `~/.config/embo`, `~/.config/mgr` or `~/.mgr` stays in place. New
Mac hubs use `~/.config/inko`. Scripts can use `INKO_AGENT`; `EMBO_AGENT`
and `MGR_AGENT` still work. Use the same identity if setting multiple names.

## Homebrew

```sh
brew install sbsto/tap/inko
```

If Homebrew reports an untrusted tap, review the [formula](Formula/inko.rb).
If you trust it, run `brew trust --formula sbsto/tap/inko` and retry the install.

## Mac setup

Install [Rex](https://www.superlogical.com/rex/) with its CLI and sign in to
OpenCode, Codex or agy. Open a local Rex terminal in your project and run:

```sh
inko init
```

Choose an installed AI client and a model with the arrow keys, then press
Enter. Type to filter long model lists. Inko starts a local hub and opens
your chat.
Run `inko` to return, or `inko hub` to see which hub you are using.
Agents can run commands and edit files with your account's permissions.
Use a project and AI provider you trust.

To connect to an existing hub on a trusted, paired Rex host, use
`inko connect HOST` instead of `inko init`.

## Pair an iPhone with your Mac

After `inko init`, open Tailscale on the Mac and sign in. Run `inko pair`
in a private terminal on the Mac. Inko installs a per-user phone bridge
and opens Tailscale in your browser. Approve the bridge shown by Inko with the same
account. Your network needs MagicDNS and HTTPS certificates enabled.
Issuing the first certificate can take a minute. Tailscale certificates
publish the bridge DNS name in public certificate transparency logs.

Sign into Inko on the iPhone with that account. Scan the QR code or paste
the entire line containing the host and six-digit code. It expires after
five minutes or three incorrect attempts. Run `inko devices` to see paired
phones and `inko revoke DEVICE_ID` to disconnect one.

New Mac and Linux phone bridges use `inko` on your own network. If another
device uses that name, Inko tries a name based on the machine, such as
`studio-inko`. This can make the machine name public in the certificate
logs. Use iPhone build 15 or later for these names. Existing `lab-mgr`
bridges keep their name, registration and paired devices. If both names
are taken, ask your admin to identify the new bridge in Tailscale Machines
and free the requested name. Keep the private state directory intact.
The bridge starts at login. Keep the Mac awake and connected to use it.
On a fresh Mac, state lives in `~/.config/inko/phone` and the LaunchAgent
is `~/Library/LaunchAgents/com.sbsto.inko.phone.plist`. After a CLI upgrade,
`inko pair` checks and refreshes the bridge when needed. Phones may briefly
disconnect. Paired devices and revocations stay in place. The previous
executable is kept under `phone/.previous-*`.

Remote hubs require pairing on the hub itself. With the updated bridge,
switching to a remote hub pauses this Mac's phone network listener until
you select the local hub again. Its Tailscale registration and name remain
reserved. Use `inko devices --local` and
`inko revoke DEVICE_ID --local` to manage phones already paired with the Mac.
Linux still uses a separately configured service.

## mise

On Mac or Linux:

```sh
mise use -g github:sbsto/homebrew-tap@latest
inko --help
```

## Linux setup

Run `inko serve` in the foreground. From a second terminal, run `inko agents`.
The Mac setup commands and bundled Rex interface are macOS features.

## External commands

Install a trusted executable named `inko-NAME` beside the Inko binary, in
`~/.local/bin`, or on your `PATH`, in that order of precedence. Run it from
an owner terminal with `inko NAME [arguments...]`. Plugins are installed
separately and run with your account's permissions. Built-in commands take
precedence. Put plugin options after the name, for example `inko NAME --json`.
Inko rejects `inko --json NAME` locally for external commands.

## MCP servers

From an owner terminal on the hub, register a trusted server and choose
which tools an agent can use:

```sh
inko mcp add docs --url https://docs.example.org/mcp --desc 'Search documentation'
inko mcp set chief docs on-demand --tools search
inko mcp access chief
inko mcp --help
```

`on` lists tools immediately, `on-demand` loads schemas when requested, and
`off` hides and blocks the server. The default for new servers is `on-demand`;
use `--default off` for sensitive services. Plan mode keeps the same grants.
Codex receives a bridge on managed launches. OpenCode and Antigravity can use
`inko mcp tools` and `inko mcp call docs__search` in managed turns.
For native tools, run `inko mcp install opencode` or `inko mcp install agy`
from an owner terminal on each execution host between turns. Replace
`install` with `uninstall` to remove a managed adapter. The bundled Rex
interface has an MCP panel under **Ctrl+5**.

Use `--auth token` for a hidden prompt or `--auth oauth` followed by
`inko mcp login NAME`. Use `--secret-env NAME` for local stdio credentials.
Keep secrets out of URLs, descriptions and command arguments. Tool results
are visible to the agent. Only register programs you trust with your account.

## Shared rooms

Use `inko users add NAME`, then `inko rooms create ROOM AGENT NAME` and
`inko rooms list`. A room shares its entire text history with its members.
Use a dedicated agent: it keeps its native session, workspace and tool
permissions. On a local Mac hub, `inko pair --user NAME` sets up the bundled
phone bridge. On Linux, configure the phone service first.

## Manual downloads

Choose the archive and matching `.sha256` file from the same
[release](https://github.com/sbsto/homebrew-tap/releases/latest).

| Platform | Archive |
| --- | --- |
| Mac, Apple Silicon | `inko-darwin-arm64.tar.gz` |
| Mac, Intel | `inko-darwin-amd64.tar.gz` |
| Linux, x86-64 | `inko-linux-amd64.tar.gz` |
| Linux, ARM64 | `inko-linux-arm64.tar.gz` |

Verify the checksum before extracting. The Mac archives include `install-mac.sh`.

## Updates

Use `inko version`, `inko --version` or `inko -v` to see the installed CLI
version, even before choosing a hub. `inko version --json` returns a
`version` string. The running hub may still be on an earlier version.

On a Mac hosting its own hub, use `inko update --check` and `inko update`.
These commands support Homebrew from v0.2.15 and mise from v0.2.16.
The first reads the published version and running hub version without
changing services. The second waits briefly for work to finish, upgrades
the installation that started the command if needed, activates the
new hub and refreshes an installed phone bridge. Phones may disconnect
briefly and pending invitations expire. Paired devices remain registered.
If work is still active or held, finish it and retry. If the CLI is already
current, retrying can finish activation without downloading it again.

For an older CLI, upgrade `sbsto/tap/inko` once with Homebrew or use
`mise upgrade --global --no-prune github:sbsto/homebrew-tap` for mise.
The mise updater checks the active global installation. It leaves pinned
versions alone. To opt in, set `version = "latest"` for
`github:sbsto/homebrew-tap` in your global mise config.
Remote hubs must be updated on their host. Linux services remain under
your service manager's control.
