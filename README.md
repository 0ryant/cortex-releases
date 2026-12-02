# Cortex releases

<img src="assets/cortex.png" alt="Cortex" width="96">

Cortex gives AI agents project context and durable memory between chats. Start
with one small project, index a few useful sources, and check whether the next
chat recalls the right decision with a source you can verify.

This repository contains public release documentation. Release assets include
portable binaries, installation helpers, checksums and matching source. The
development repository and its history remain separate.

## Cortex 0.9.0 R1

The first public prerelease is **[cortex-v0.9.0-r1](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.0-r1)**.
Use this experimental soak release on a fresh project and store. Stable 1.0 qualification is in progress.

| Use | Download | Start here |
| --- | --- | --- |
| Standalone CLI on Windows with Codex or Claude Code | [Native Windows x86-64 ZIP](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.0-windows) | [Windows CLI and Chocolatey](docs/WINDOWS_CLI.md) |
| Protected project store, Codex MCP and hooks on Windows | [Windows/WSL x86-64 ZIP](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-windows-wsl-x86_64.zip) | [Setup guide](docs/guides/CORTEX_0_9_USER_GUIDE.md#start-a-fresh-windows-and-wsl-project) |
| Ordinary CLI on Linux without building | [GNU/Linux x86-64 archive](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-x86_64-unknown-linux-gnu.tar.gz) | [Linux installation](docs/guides/CORTEX_0_9_USER_GUIDE.md#run-the-linux-portable-archive) |
| Ordinary CLI built with Cargo | [crtx 0.9.0 on crates.io](https://crates.io/crates/crtx/0.9.0) | [Standalone quickstart](docs/QUICKSTART.md) |

Recommended hosts are Ubuntu 24.04 x64 for the Linux archive, and Windows 11 x64
with PowerShell 7.4+, Python 3 and Ubuntu 24.04 on WSL2 with systemd for the
protected profile. The protected installer creates a separate non-login writer
and stores its data on native ext4. Existing Cortex stores are not adopted or
migrated by that setup. Cargo installation alone does not provision this profile.

For a source installation, use Rust 1.98 or later, a native C/C++ toolchain and
CMake. On Windows, use the MSVC toolchain and Visual Studio C++ Build Tools.

```sh
cargo install crtx --version 0.9.0 --locked
cortex --version
cortex --print-config
```

Before initializing, choose and check a fresh data location if Cortex is already
installed. Follow the quickstart for the ordinary CLI; follow the Windows/WSL
setup guide for the protected store.

## Verify the download

Download [SHA256SUMS.txt](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/SHA256SUMS.txt)
from the same tag. Verify the selected archive before extracting or running it.
On Linux, with the archive and checksum file in the same directory:

```sh
grep '  cortex-0\.9\.0-r1-x86_64-unknown-linux-gnu\.tar\.gz$' SHA256SUMS.txt |
  sha256sum --check --strict
```

On Windows, compare this result with the matching line in `SHA256SUMS.txt`:

```powershell
Get-FileHash -Algorithm SHA256 .\cortex-0.9.0-r1-windows-wsl-x86_64.zip
```

The executables are unsigned. Verify the archive digest before use. The public [build receipt](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/build-receipt.json)
binds the published binary to its source, build settings and checks.

## Get value from it

Read [Get value from Cortex 0.9.0](docs/guides/CORTEX_0_9_DAILY_USE.md) for a first
source-recall exercise and a decision that survives a new chat. Ask for citations,
review candidates before acceptance, and refresh indexed sources when they change.
New projects can answer from indexed files before they have accepted memories.

The protected profile has scoped context, capture, controls, status, jobs,
startup capsule, active-memory reads and restrictive source-index revocation.
Memory acceptance/editing and Rules administration use the offline operator
routes with the selected service stopped. Capture and retrieval do not promote
observations into approved Rules or execution authority. A startup capsule can
include existing locally approved Rules after fresh verification.

Codex configuration and hooks must be reviewed, loaded and trusted in the actual
client. A staging command or protocol check does not prove that the user's chat
is connected or that its hooks run. Use the setup guide's verification steps.

## Source, support and release scope

- [Corresponding source and build information](SOURCE.md)
- [Release changes](CHANGELOG.md)
- [Publisher checklist](RELEASE-CHECKLIST.md)
- [Project and offline operator commands](integrations/soak09/README.md)
- [Install and packaging issues](https://github.com/0ryant/cortex-releases/issues)

Report the release tag, platform, client version and a content-free error when
possible. Do not attach stores, transcripts, credentials or private documents.
This prerelease is distributed through GitHub archives and the standalone Cargo
package; it does not advertise APT, DNF or Chocolatey installation channels.

## License

Cortex 0.9.0 is **AGPL-3.0-or-later**. See [LICENSE](LICENSE), the source offer and
third-party notices supplied with the matching source archive.
