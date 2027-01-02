# Install or upgrade to Cortex 0.9.4

Cortex 0.9.4 is an **unsigned prerelease** for Windows x64 and Linux x86-64.
Download it from the [0.9.4 release page](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.4).

0.9.4 makes Cortex build on **macOS**, where 0.9.3 does not compile. Nothing
else in the program changed. On Windows and Linux, upgrade only to keep
versions the same.

## Check the download

Compare the full SHA-256 with the line for that file in `SHA256SUMS`. Stop
if they differ.

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath '.\cortex-0.9.4-x86_64-pc-windows-msvc.zip'
```

```bash
sha256sum cortex-0.9.4-x86_64-unknown-linux-gnu.tar.gz
```

**Windows** needs the x64 Visual C++ v14 Redistributable, 14.51.36247 or
later, from [Microsoft](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-170).
**Linux** needs glibc 2.39 or later, as in Ubuntu 24.04.

## Start with a new store

Extract the archive into its own folder. Set `CORTEX_DATA_DIR` to a new,
private folder. Use `.\cortex.exe` on Windows and `./cortex` on Linux where
this page shows `cortex`.

```text
cortex --version
cortex --print-config
cortex init
cortex doctor --strict
```

Expect `cortex 0.9.4`. Before running `init`, check that `data_dir`,
`db_path` and `event_log_path` all point to the new folder.

## Install on macOS

There is no macOS download. Build it with Cargo. You need Rust 1.98.1, the
Xcode command line tools, CMake and Perl.

```bash
export LIBSQLITE3_FLAGS='-USQLITE_ENABLE_LOAD_EXTENSION -DSQLITE_OMIT_LOAD_EXTENSION'
cargo install crtx --version '=0.9.4' --locked
cortex --version
```

Our automated checks build and test the source on macOS. We have not tried
it on a personal Mac.

## Upgrade from 0.9.3

Stop every Cortex server, replace the program everywhere that shares the
store, then start again. There is no migration, and vaults open as they are.
If you use the Claude plugin, update it and the program together.

## Upgrade from 0.9.0

**0.9.0 cannot open a store once 0.9.4 has used it.** Your backup is the only
way back. Keep the old executable until you have finished checking.

1. Stop every Cortex server and close the apps that start one.
2. Back up with the **old** executable into a new, private folder, then
   verify that backup.

   ```text
   cortex backup --output PATH_TO_NEW_BACKUP
   cortex restore verify-backup --manifest PATH_TO_NEW_BACKUP/BACKUP_MANIFEST
   ```

3. Practise going back. Copy `cortex.db` and `events.jsonl` from the backup
   into an empty folder. Point `CORTEX_DATA_DIR` at that copy and run
   `cortex memory list` with the old executable.
4. Point 0.9.4 at your real store and check it. The first command that opens
   the store applies two migrations, 025 and 026.

   ```text
   cortex doctor --strict
   cortex audit verify
   cortex memory list
   ```

5. Look for a few decisions you rely on. Then switch every app and server
   that shares the store to 0.9.4 before you start any of them.

If you ran the Claude backend on 0.9.0 with `RUST_LOG=debug`, rotate that
API key. Older logs can contain it.

**To go back to 0.9.0**, stop everything and restore the backup into an empty
folder as in step 3. Anything saved after the backup is lost. A note you
revoked after the backup becomes available again, so revoke it again before
you reconnect an app.

The Windows/WSL kit from 0.9.0 R1 has no 0.9.4 installer. Leave it on 0.9.0.

## Protect what you store

An ordinary store is **plaintext**. Anyone who can read the folder can read
your notes, event log and backups. Keep them on private, encrypted storage.

`cortex vault create` makes a separate encrypted store for the plugins. Keep
its recovery identity somewhere else and test it on a copy before you rely
on it. Losing every identity makes the vault unreadable. Start with
`cortex vault --help`.

If Cortex reports that a vault's database and ledger disagree, stop every
app and keep the whole folder, including hidden files. Run
`cortex vault verify-store` on a separate copy. 0.9.4 cannot repair a vault
in place.

## Connect an assistant

- **Claude Code**: run `cortex connect claude-code` and review the settings
  it prints, or use the [Claude plugin](../plugins/claude/README.md).
- **Codex**: run `cortex connect codex`.
- **ChatGPT and Codex desktop on Windows**: the release includes an
  experimental package, `cortex-openai-windows-x64-0.9.4.zip`, with its own
  README. No app directory has approved it.

A connected app can send the text it retrieves to its own provider. Use
invented examples until you are happy with the setup.

## Build it yourself

The matching source is `cortex-0.9.4-source.zip` on the release page. It
includes every dependency, so it builds offline. Follow `BUILD.md` inside it.

## Benchmarks

Our three strongest results of six on [OmniMemEval](https://github.com/MemTensor/OmniMemEval), a public test suite for AI memory:

| Test | Cortex with Claude Opus 5.6 | Next best reproduced entry |
| --- | ---: | ---: |
| LongMemEval-S | **99.60%** (498 of 500) | 98.40% |
| LoCoMo | **97.34%** (1,499 of 1,540) | 95.19% |
| HaluMem Medium | **90.25%** (3,129 of 3,467) | 88.66% |

[Pull request 52](https://github.com/MemTensor/OmniMemEval/pull/52) has all six results, every answer and a script that recomputes the scores. It is still under review, so these are not official board entries yet.

**How to read them.** Cortex found the evidence, Claude Opus 5.6 wrote the answers and GPT-4o mini marked them. Many other entries use a smaller answer model, so this is not a like-for-like ranking. We ran the tests ourselves on 29 and 30 December 2026 with an earlier 0.9.3 benchmark build, not these release files. The LongMemEval-S and LoCoMo questions were also used while we developed Cortex. The comparison is from 31 December 2026 and leaves out scores that vendors published from their own test setups.
