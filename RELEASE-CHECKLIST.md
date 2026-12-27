# Release checklist

Use this checklist when updating `0ryant/cortex-releases`. Keep Rust code,
engineering history, review fixtures and build logs in the development
repository or a private workspace. Attach corresponding source to each
binary release. Keep the instructions for existing downloads in place
until replacements are published and verified.

## Documentation or plugin preview

- [ ] Identify the target commit and enumerate changed paths. Review the
      page links, changelog, licence, artwork and package contents.
- [ ] Label each version by availability. Readers should know which CLI
      to use, whether it ships with the plugin and where its data lives.
- [ ] Confirm relative links and anchors, then check the published files
      in a signed-out session. Compare the public bytes to the reviewed copy.
- [ ] Validate the Claude directory package from a clean checkout. Keep
      vendor submission, approval and marketplace publication separate.
- [ ] Verify any score against the published methodology and label
      research results separately from plugin and release tests.
- [ ] Keep prompts, keys, personal paths, reviewer-only material and
      diagnostic captures out of the distribution tree.

## Check all three distribution channels

| Surface | Check independently |
| --- | --- |
| GitHub | Confirm the intended tag, files, licence, checksums, matching source and fresh install instructions. Test public links signed out. |
| crates.io | Confirm the current `crtx` version, rendered README, public homepage, dependency versions and a locked install in an isolated root. The executable is `cortex`. |
| Chocolatey | Confirm moderation status, installer checksum and dependency floor. Inspect the packed `iconUrl` and load the gallery image on the exact version page. Test the shim and executable version. |

A documentation commit changes GitHub. A new registry README or gallery
description needs an authorised package update. Use the matching release
tag to inspect what shipped. Keep the descriptions in the working tree
ready for the next package.

## Binary release

The following steps record the 0.9.0 R1 packaging contract. For a new
version, first agree the target names, platforms and source identities.

## Prepare the exact release

- [ ] Freeze the binary source, lockfile, build settings and corrected helper files.
- [ ] Use tag `cortex-v0.9.0-r1` and mark the GitHub release as a prerelease.
- [ ] Bind every executable and installer/helper to the reviewed source snapshot.
- [ ] Stage only the two platform archives, matching source ZIP, checksums and
      sanitized public `build-receipt.json` listed in the changelog.
- [ ] Include AGPL license and all required third-party notices/source materials.
- [ ] Review the source ZIP as an explicit file allowlist. Exclude private runtime
      inventory, credentials, stores, transcripts, host details and work records.
- [ ] Supply complete source build/install instructions and accessible exact
      dependency source; verify the source offer meets the delivered binaries.
- [ ] Generate final checksums after packing. Verify extracted bytes and modes.

## Verify the supported routes

- [ ] Test the packaged Linux executable on a fresh private Ubuntu 24.04 x64 store.
- [ ] Test Windows 11 / PowerShell 7.4+ / Ubuntu 24.04 WSL2 fresh installation,
      including writer restart, pinned store identity and client launch.
- [ ] Exercise MCP discovery and scoped calls through the packaged Windows launcher.
- [ ] Review the generated Codex PowerShell hook commands and their quoting.
- [ ] Keep installed protocol checks distinct from actual Codex reload, trust and
      native hook emission. Document what was and was not observed.
- [ ] Check source intake/refresh, jobs, context, candidate review and offline
      export/restore using the documented supported workflow.
- [ ] Preserve fresh-store-only and candidate authority boundaries; make no stable
      1.0, elapsed-soak, independent qualification or unverified signing claim.

## Publish and read back

- [ ] Review README, changelog and customer guides against the final assets.
- [ ] Replace preparation-only publication wording once the assets exist; retain
      the experimental soak/prerelease label.
- [ ] Publish the corresponding source at the same time as the binaries.
- [ ] Verify the release page, all assets and corresponding source anonymously.
- [ ] Download every published asset and compare size and SHA-256 with the final
      receipt; check source and binary archive inventories.
- [ ] Check tag-pinned download links, all relative documentation links and icons.
- [ ] Enable the release repository issue tracker for installation/support reports.

Do not advertise APT, DNF, Chocolatey, an untested architecture or executable
signatures merely because another product has those channels. Record any newly
qualified channel separately.
