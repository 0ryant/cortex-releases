# Cortex 0.9.0 standalone quickstart

Try a handoff with one invented project decision. You can check the result in the terminal before connecting an assistant.

| Choose a setup | What you get |
| --- | --- |
| Standalone 0.9.0, below | Local CLI and optional MCP server. [Windows ZIP](WINDOWS_CLI.md) or [Linux R1 archive](guides/CORTEX_0_9_USER_GUIDE.md#run-the-linux-portable-archive) if you prefer a ready-made binary. |
| [0.9.0 setup guide](guides/CORTEX_0_9_USER_GUIDE.md) | A separate Windows/WSL R1 project store, dedicated writer and optional Codex hooks. |
| [0.9.4 prerelease](CORTEX_0_9_4.md) | Windows and Linux builds with the plugins and the optional encrypted store. |

Both 0.9.0 setups store data in plaintext. Use private, encrypted storage. A connected app can pass retrieved text to its model provider. Keep customer information, keys and credentials out of this trial.

**Already use Cortex?** Follow the [side-by-side pilot](#side-by-side-pilot-for-an-existing-installation) before installing or running 0.9.0. A store-opening command such as `memory list` can apply migrations. Legacy records can then be ineligible for recall, and the older binary can refuse the migrated database. Keep the working binary, store, and agent configuration together.

## 1. Install and check your store

For a first installation, install from [crates.io](https://crates.io/crates/crtx/0.9.0) with Rust 1.98 or later, a native C/C++ toolchain, and CMake.

```bash
cargo install crtx --version 0.9.0 --locked
cortex --version
cortex --print-config
```

Confirm the version is `0.9.0`. Check `data_dir`, `db_path` and `event_log_path` in the printed config. If you set `CORTEX_CONFIG` explicitly, also check that path under `env`. Stop if they point to an existing store or a location you did not intend to use.

```bash
cortex init
cortex doctor --strict
```

### Side-by-side pilot for an existing installation

Back up the live store with the executable currently serving it. Keep its PATH entry, hooks and MCP declaration pointed at the legacy installation. Extract the verified 0.9.0 archive to a separate directory, or install into a different Cargo root with `cargo install crtx --version 0.9.0 --locked --root PATH_TO_TRIAL_INSTALL`. Use the trial executable's absolute path.

**Windows.** Open a dedicated PowerShell terminal for the pilot. Replace the executable path and set all three data paths explicitly, since database and event-log overrides can take precedence over the data directory.

```powershell
$trialExe = 'C:\path\to\verified\cortex-0.9.0\cortex.exe'
$trial = Join-Path $env:LOCALAPPDATA ('CortexPilot09-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $trial | Out-Null
$env:CORTEX_CONFIG = Join-Path $trial 'config.toml'
New-Item -ItemType File -Path $env:CORTEX_CONFIG | Out-Null
$env:CORTEX_DATA_DIR = Join-Path $trial 'data'
$env:CORTEX_DB_PATH = Join-Path $env:CORTEX_DATA_DIR 'cortex.db'
$env:CORTEX_EVENT_LOG_PATH = Join-Path $env:CORTEX_DATA_DIR 'events.jsonl'
Remove-Item Env:CORTEX_WRITER_PROFILE -ErrorAction SilentlyContinue
function cortex09 { & $trialExe @args }
cortex09 --version
cortex09 --print-config
```

Check that the binary reports 0.9.0 and that `env.CORTEX_CONFIG`, `data_dir`, `db_path` and `event_log_path` all refer to the new pilot directory.

**Linux.** Open a dedicated Bash shell. Set `trial_exe` to the full path of the verified 0.9.0 executable.

```bash
trial_exe=/absolute/path/to/cortex
trial=$(mktemp -d) || exit 1
export CORTEX_CONFIG="$trial/config.toml"
touch "$CORTEX_CONFIG" || exit 1
export CORTEX_DATA_DIR="$trial/data"
export CORTEX_DB_PATH="$CORTEX_DATA_DIR/cortex.db"
export CORTEX_EVENT_LOG_PATH="$CORTEX_DATA_DIR/events.jsonl"
unset CORTEX_WRITER_PROFILE
cortex09() { "$trial_exe" "$@"; }
cortex09 --version
cortex09 --print-config
```

**Both platforms.** Confirm version 0.9.0 and check that `data_dir`, `db_path`, `event_log_path` and `env.CORTEX_CONFIG` belong to your new pilot before running `cortex09 init` and `cortex09 doctor --strict`. **Use `cortex09` in place of `cortex` in every remaining example** in this shell. Keep the paths locally if you want to return to the pilot. The Bash example uses temporary storage that the operating system may clear.

If you connect a pilot client, pin the absolute 0.9.0 executable path and the same four environment variables in its MCP launch configuration. An already-running client keeps its own process environment. Verify the pilot store in a fresh chat before testing recall. 0.9.0 has no supported procedure to adopt an older store.

## 2. Connect an agent

This step is optional. For a terminal-only trial, skip to [Remember](#3-remember).

```bash
cortex connect codex
```

For Claude Code or Cursor, use `cortex connect claude-code` or `cortex connect cursor`. These commands print a declaration for `cortex serve`. They leave the host files unchanged. Check the executable path, add any custom store settings and review the declaration before merging it. Give a pilot server a distinct name. Restart the app.

## 3. Remember

Suppose a demo runbook requires a staging health check. Simulate an assistant proposing that decision and inspect the review queue.

```bash
cortex memory note "Run the staging health check before deploying" --source agent
cortex memory list --status candidate
```

Find the new candidate and copy its ID. Ordinary search omits it until you accept it. Check the wording against the runbook. For this example, replace `MEMORY_ID` with that ID.

```bash
cortex memory accept MEMORY_ID
```

Keep the source accurate. The default `memory note` is for your own words and becomes active immediately. Explicitly label agent proposals with `--source agent`. Accepting a proposal preserves its origin.

## 4. Recall

Open a fresh chat connected to the trial store. Leave the decision out of the question.

> Use Cortex to find what we decided about staging. Show me the memory you used.

Compare the returned ID with the one you accepted. Check the same search in the terminal.

```bash
cortex memory search "staging health check" --explain
```

## 5. Inspect or correct

Check the memory ID and its eligibility. If the runbook changes, review the correction options. An edit records a replacement and a reason.

```bash
cortex why memory MEMORY_ID
cortex memory edit --help
cortex memory review --help
```

If the terminal finds the accepted note but the assistant misses it, check the executable and store paths in the host configuration before creating another note.

Run this against the verified fresh pilot store when checking its health.

```bash
cortex doctor --strict
```

For the protected Windows/WSL profile, use the [0.9.0 setup guide](guides/CORTEX_0_9_USER_GUIDE.md).
