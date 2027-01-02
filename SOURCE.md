# Corresponding source

Match the source to the tag printed on the download page. The GitHub
buttons labelled **Source code** archive this distribution repository.
For the Rust application use the named source ZIP below.

| What you have | Where to look |
| --- | --- |
| 0.9.4 Windows or Linux | [Matching source ZIP](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.4/cortex-0.9.4-source.zip), [receipt](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.4/build-receipt.json) and [checksums](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.4/SHA256SUMS). It includes every dependency. Follow `BUILD.md` inside. |
| 0.9.3 Windows or Linux | [Matching source ZIP](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.3/cortex-0.9.3-source.zip), [receipt](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.3/build-receipt.json) and [checksums](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.3/SHA256SUMS). It includes every dependency. Follow `BUILD.md` inside. |
| 0.9.0 Linux or Windows/WSL R1 | [R1 source and checksums](#cortex-090-r1) |
| Native 0.9.0 Windows ZIP | [Windows receipt and source mapping](#native-windows) |
| Claude Code plugin | [Plugin files](plugins/claude/README.md). The plugin does not bundle an application executable. |

Product development belongs in `0ryant/cortex`. You can access the public
release archives without access to that repository.

## Cortex 0.9.0 R1

R1 ships Cortex under AGPL-3.0-or-later. The source and binaries are available from
the same release tag without signing in.

- [Matching source ZIP](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-source.zip)
- [Public build receipt](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/build-receipt.json)
- [SHA-256 checksums](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/SHA256SUMS.txt)

Both R1 binary archives use the same executable, built from the public `crtx`
0.9.0 package at source baseline `0f0460797528284175779289094adca29ac2d44e`.
The source ZIP includes all 17 exact Cortex crate archives, the pinned CLI
lockfile within its crate, the toolchain and build recipe, license, and
instructions for fetching the checksum-pinned dependency sources.

The [Windows/WSL ZIP](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-windows-wsl-x86_64.zip)
includes the corresponding PowerShell, Python, service and installation
scripts as readable files under `integrations/soak09`. Check their hashes in
`soak09-manifest.json`. The build receipt supplies the binary, source and
packaging identities.

## Native Windows

[Chocolatey 0.9.0](https://community.chocolatey.org/packages/cortex/0.9.0)
installs the native Windows archive. Use the
[tagged Chocolatey source](https://github.com/0ryant/cortex-releases/tree/cortex-v0.9.0-windows/packaging/chocolatey)
to inspect the published installer. The description on the development
branch can change before the next package release.

The [native Windows release](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.0-windows) uses the same published crate source and locked dependency graph. Its build receipt identifies the Windows MSVC target and the archive and executable checksums. The Chocolatey package uses that exact Windows archive.

## Rebuild or inspect

Extract the source ZIP and follow its `README.md` for the exact build recipe.
For everyday use, follow the [setup guide](docs/guides/CORTEX_0_9_USER_GUIDE.md).
Report a problem with the source download through the [issue tracker](https://github.com/0ryant/cortex-releases/issues).
The license is in [LICENSE](LICENSE).
