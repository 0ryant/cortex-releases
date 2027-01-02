# Changelog

Use [the downloads table](README.md#choose-a-download) to match a guide
to the executable you have. The R1 kit, the native Windows ZIP and the
plugin preview have different requirements.

## Cortex 0.9.4

Tag `cortex-v0.9.4` ships unsigned prerelease builds for Windows x64 and Linux
x86-64.

- **Cortex builds on macOS.** 0.9.3 does not compile there, so
  `cargo install crtx --version 0.9.3` fails. There is no macOS download. See
  [how to install on macOS](docs/CORTEX_0_9_4.md#install-on-macos).
- Nothing else in the program changed. Stores and vaults from 0.9.3 open
  without a migration.

## Cortex 0.9.3

Tag `cortex-v0.9.3` ships unsigned prerelease builds for Windows x64 and Linux
x86-64. Read [how to upgrade](docs/CORTEX_0_9_3.md#upgrade-from-090) before
opening an existing store.

- **Optional encrypted store.** `cortex vault` creates a separate store for the
  plugins with SQLCipher, an encrypted event ledger and recovery identities.
  Ordinary stores stay in plaintext.
- **Resume your own decisions.** A short decision you record yourself with
  `cortex memory note --source operator --domain workspace:NAME` can be found
  by Resume. It is labelled as your assertion, without attestation.
- **High-sensitivity memories stay hidden** from MCP browsing, search and
  exact lookup.
- **Search past sessions** by topic and date with
  `cortex object context-pack --session-rank`, and turn transcripts into dated
  turns with `cortex object meeting`.
- **Stricter remote AI rules.** Claude models must be on an allowed list.
  Recorded pages go to a remote writer only if you name it in the settings.
- **Two migrations**, 025 and 026. 0.9.0 refuses an upgraded store.
- **Benchmarks.** On the public OmniMemEval suite, Cortex with Claude Opus 5.6
  answering scored **99.60%** on LongMemEval-S, **97.34%** on LoCoMo and
  **90.25%** on HaluMem Medium. We ran these ourselves with an earlier 0.9.3
  build and they are still under review.
  [How to read them](docs/CORTEX_0_9_3.md#benchmarks).


- Algol published the [Claude Code plugin files](plugins/claude/README.md)
  for inspection. They need the 0.9.3 CLI. No app directory has listed them.
- [Resume, Inspect and Note](docs/plugins/README.md) cover different jobs.
  Resume checks decisions against human sources. Inspect opens an exact
  public passage. Note queues a suggestion for local review. Acceptance
  keeps its original authorship.
- Read [how data moves](docs/plugins/PRIVACY.md), the [terms](docs/plugins/TERMS.md)
  and the [benchmark methods and limitations](docs/plugins/BENCHMARKS.md).
  Research scores describe specific runs with their own readers and judges.
- Work planned for 0.9.2 rolls into 0.9.3. Keep 0.9.0 stores separate
  while trying later builds. The [side-by-side instructions](docs/QUICKSTART.md#side-by-side-pilot-for-an-existing-installation)
  explain how to isolate the executable, data and client settings.

## Cortex 0.9.0 for native Windows

The [Chocolatey package](https://community.chocolatey.org/packages/cortex/0.9.0)
was approved on 4 December 2026. Its listing and the
[crates.io CLI](https://crates.io/crates/crtx/0.9.0) describe separate
install routes. Changes to these guides do not replace either package.

Tag `cortex-v0.9.0-windows` ships the standalone x86-64 Cortex CLI. The Chocolatey package pins this archive by SHA-256. The [Windows CLI guide](docs/WINDOWS_CLI.md) covers installing the CLI, connecting Codex or Claude Code, and carrying a reviewed project decision into a fresh chat.

## Cortex 0.9.0 R1

Tag: `cortex-v0.9.0-r1`. The program reports version `0.9.0`; `r1` identifies this
corrected distribution.

This release brings the Windows/WSL protected project profile and the standalone
Linux CLI into a public distribution repository. The Windows bundle uses the
registry-compatible 0.9.0 source and corrected setup/client scripts, including
Windows PowerShell hook invocation. It includes the writer reconnect and MCP
metadata compatibility fixes needed by the protected profile.

The profile supports source intake and refresh, bounded current project context,
background extraction jobs, candidate capture, continuity checkpoints, startup
capsules and active-memory reads. Operator-reviewed memory and Rules changes
remain separate offline actions. The [setup guide](docs/guides/CORTEX_0_9_USER_GUIDE.md)
and [daily-use guide](docs/guides/CORTEX_0_9_DAILY_USE.md) cover the supported loop.

Release assets

- `cortex-0.9.0-r1-windows-wsl-x86_64.zip`
- `cortex-0.9.0-r1-x86_64-unknown-linux-gnu.tar.gz`
- `cortex-0.9.0-r1-source.zip`
- `SHA256SUMS.txt`
- `build-receipt.json`

The protected profile requires a fresh store. This is an experimental soak
candidate, with no stable 1.0, elapsed qualification or general migration claim.
Actual Codex configuration, reload and hook trust must be checked on each
installation. No package-repository or executable-signing channel is claimed.
See [SOURCE.md](SOURCE.md) for the binary-specific source mapping requirements.
