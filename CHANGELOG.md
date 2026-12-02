# Changelog

## Cortex 0.9.0 for native Windows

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
