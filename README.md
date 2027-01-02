# Cortex releases

<img src="assets/cortex.png" alt="Cortex" width="96">

Cortex helps you pick up a project in a new coding chat. Save a decision,
keep its source nearby and check that your next assistant can explain it.
Start with one project and a decision you already know how to verify.

**Available to download · [0.9.4 prerelease](docs/CORTEX_0_9_4.md)** for Windows x64
and Linux x86-64. On a Mac, [build it with Cargo](docs/CORTEX_0_9_4.md#install-on-macos).
It has an optional encrypted store and the
[Claude Code plugin](plugins/claude/README.md). The 0.9.0 downloads remain
available. Once 0.9.4 opens a 0.9.0 store, 0.9.0 cannot open it again, so
[back up first](docs/CORTEX_0_9_4.md#upgrade-from-090).

**Benchmarks:** on the public OmniMemEval suite, Cortex with Claude Opus 5.6
answering scored **99.60%** on LongMemEval-S, **97.34%** on LoCoMo and **90.25%**
on HaluMem Medium. These are our own runs with an earlier 0.9.3 build and are
still under review. See [how to read them](docs/CORTEX_0_9_4.md#benchmarks).

## Choose a download

| What you want to do | Download | Instructions |
| --- | --- | --- |
| Install or upgrade to 0.9.4 on Windows x64 or Linux x86-64 | [0.9.4 files and checksums](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.4) | [Install, upgrade and go back](docs/CORTEX_0_9_4.md) |
| Install 0.9.4 on macOS | [crtx on crates.io](https://crates.io/crates/crtx/0.9.4) | [Install on macOS](docs/CORTEX_0_9_4.md#install-on-macos) |
| Install with Chocolatey on Windows x64 | [Approved Cortex 0.9.0 package](https://community.chocolatey.org/packages/cortex/0.9.0) | [Installation and PATH checks](docs/WINDOWS_CLI.md#install-the-native-cli) |
| Use the standalone 0.9.0 CLI on Windows x64 | [Native ZIP and checksums](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.0-windows) | [Windows CLI and Chocolatey](docs/WINDOWS_CLI.md) |
| Run the 0.9.0 CLI on Linux x64 | [Linux archive](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-x86_64-unknown-linux-gnu.tar.gz) | [Portable installation](docs/guides/CORTEX_0_9_USER_GUIDE.md#run-the-linux-portable-archive) |
| Use a separate writer and Codex hooks on Windows | [Windows/WSL kit](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-windows-wsl-x86_64.zip) | [Fresh project setup](docs/guides/CORTEX_0_9_USER_GUIDE.md#start-a-fresh-windows-and-wsl-project) |
| Build 0.9.4 from crates.io | [crtx on crates.io](https://crates.io/crates/crtx/0.9.4) | [Build flags](https://crates.io/crates/crtx/0.9.4) |
| Build the standalone 0.9.0 CLI | [crtx on crates.io](https://crates.io/crates/crtx/0.9.0) | [Standalone quickstart](docs/QUICKSTART.md) |

Check the SHA-256 against the file on the matching release page before
extracting. The [R1 downloads](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.0-r1)
report `0.9.0`. R1 identifies the packaging revision.

**Already running Cortex?** Follow the [side-by-side pilot](docs/QUICKSTART.md#side-by-side-pilot-for-an-existing-installation)
before opening a store. Keep the old executable, data and client settings
together. Even a read command can open a database and apply migrations.

## Try one handoff

1. Start with the [quickstart](docs/QUICKSTART.md) and a fresh store. Use
   invented data. Verify which executable and directory the client selected.
2. Record a project decision with the reason and the file you checked. If
   an agent proposed the note, review it before accepting it.
3. Open a new chat and ask “Which check do we run before deploying, and
   where can I verify it?” Compare the answer with the file. Change one
   fact and see whether you can spot and correct stale advice.

For repeated work, use the [daily guide](docs/guides/CORTEX_0_9_DAILY_USE.md).
The [Windows/WSL profile](integrations/soak09/README.md) isolates the writer
under a separate account. This does not encrypt stored data. Keep data
and backups on private, encrypted storage. Your AI client can send
returned text to its provider.

## Plugins

Read the [three workflows and limitations](docs/plugins/README.md) before
trying the Claude Code package. It needs the 0.9.4 CLI. No app directory
has approved either plugin yet. The [research results](docs/plugins/BENCHMARKS.md) explain
which models and datasets produced the scores.

[Privacy](docs/plugins/PRIVACY.md) · [Terms](docs/plugins/TERMS.md) ·
[Changes by version](CHANGELOG.md) · [Source and rebuild instructions](SOURCE.md) ·
[Licence](LICENSE) · [Release checklist](RELEASE-CHECKLIST.md)

This repository holds release files and their documentation. Development
takes place in `0ryant/cortex`. Use the matching public source archive to
rebuild a released executable.

For help, [search public issues](https://github.com/0ryant/cortex-releases/issues).
Use a made-up example and versions if you post. Keep personal information,
credentials, logs, stores and project files off the issue tracker.
