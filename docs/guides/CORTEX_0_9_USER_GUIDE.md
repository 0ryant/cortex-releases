# Cortex 0.9.0 user guide

**0.9.0 is the published prerelease.** R1 is a packaging revision that still reports version 0.9.0. Start with a fresh store and one invented runbook. Use [Get value from Cortex 0.9.0](CORTEX_0_9_DAILY_USE.md) to check a handoff in a new chat.

The R1 Windows/WSL profile protects writes through a dedicated Linux account. Both 0.9.0 stores keep data in plaintext. Keep stores, plans and backups on private, encrypted storage. The [0.9.3 plugin and encrypted vault preview](../plugins/README.md) needs a separate, unpublished build.

If you already use Cortex, start with the [side-by-side pilot](../QUICKSTART.md#side-by-side-pilot-for-an-existing-installation) before installing or opening any store. Keep the existing agent configuration pinned to its working binary and store.

| I want to | Choose |
| --- | --- |
| Build and install the ordinary `cortex` CLI with Cargo | [crates.io](https://crates.io/crates/crtx/0.9.0) |
| Run the ordinary CLI on Linux without a build | `cortex-0.9.0-r1-x86_64-unknown-linux-gnu.tar.gz` |
| Run the standalone Windows CLI | [Native Windows ZIP](../WINDOWS_CLI.md) |
| Use a separate project writer, Codex MCP and hooks on Windows | [Windows/WSL R1 pilot](#start-a-fresh-windows-and-wsl-project) |

Get the Linux and Windows/WSL archives and checksums from the [Cortex 0.9.0 R1 release](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.0-r1). Use the Windows/WSL R1 bundle for a fresh protected pilot. It includes the writer and Codex setup fixes. Keep each binary with its own installation instructions and manifest.

## Install the ordinary CLI

### Build from crates.io

Use Rust 1.98 or later and a native C/C++ toolchain. Have CMake available. On Windows use the MSVC Rust toolchain and Visual Studio C++ Build Tools. The registry build enables AWS-LC's prebuilt NASM option for Windows. Cargo builds the `crtx` package and installs the `cortex` executable. These commands assume a first installation.

```sh
rustc --version
cargo install crtx --version 0.9.0 --locked
cortex --version
```

If the terminal cannot find `cortex`, add the Cargo bin directory to `PATH` or open a new shell after installing Rust. Before running `cortex init`, inspect `cortex --print-config` and confirm that `data_dir`, `db_path` and `event_log_path` point to fresh locations. If you set `CORTEX_CONFIG`, also check its path under `env`. For a walkthrough of the ordinary memory loop, see the [Cortex quickstart](../QUICKSTART.md).

### Run the Linux portable archive

The archive is for x86-64 GNU/Linux and was exercised on Ubuntu 24.04. Download the archive and `SHA256SUMS.txt` to the same directory. Verify the archive and run it from the extracted directory.

```sh
grep '  cortex-0\.9\.0-r1-x86_64-unknown-linux-gnu\.tar\.gz$' SHA256SUMS.txt |
  sha256sum --check --strict
```

Stop unless the correct archive prints `OK`. In an empty extraction directory with that archive, run the following.

```sh
tar -xzf cortex-0.9.0-r1-x86_64-unknown-linux-gnu.tar.gz &&
  cd cortex-0.9.0-r1-x86_64-unknown-linux-gnu &&
  ./cortex --version
```

Confirm 0.9.0. Keep this shell open and use the [Bash trial steps](../QUICKSTART.md#side-by-side-pilot-for-an-existing-installation), setting `trial_exe="$PWD/cortex"` in the extracted directory. Save the trial paths privately. Use `cortex09 connect codex` for a standard MCP declaration with this binary. For the dedicated writer and six-hook setup, use the Windows/WSL route below.

## Start a fresh Windows and WSL project

Choose this route instead of the ordinary CLI when you want Codex to use a separate project writer. Use Windows 11 x64, PowerShell 7.4 or later, Python 3 on Windows and Ubuntu 24.04 running as WSL2. Ubuntu needs systemd, Python 3 and a normal default Linux user. The installer makes the protected store in the distro's native ext4 filesystem and creates a separate non-login writer account. Your working files can stay in your Windows workspace. [Microsoft WSL systemd setup](https://learn.microsoft.com/en-us/windows/wsl/systemd)

1. Download the Windows/WSL R1 ZIP and its matching checksum from the release. In PowerShell, run `Get-FileHash -Algorithm SHA256 .\cortex-0.9.0-r1-windows-wsl-x86_64.zip` with the filename you received and compare the result with the supplied checksum before extracting it.
2. Extract the verified ZIP inside Ubuntu and enter its `cortex-0.9.0` directory. Keep a Windows-accessible copy of the extracted package for the Windows staging commands. If needed, use `chmod u+x bin/cortex` on the Linux copy.
3. Run the following in Ubuntu as your regular Linux user. Replace the distro name if `wsl --list --verbose` shows a different name for your Ubuntu 24.04 instance. Make the install plan first and review its paths and writer hash. The first command sequence only prepares the plan.

```bash
client=$(id -un)
writer=$(realpath bin/cortex)
writer_sha=$(python3 -c 'import json; print(json.load(open("soak09-manifest.json"))["binary_sha256"])')
install_args=(--instance trial --distro Ubuntu-24.04 --client-user "$client"
  --writer-binary "$writer" --writer-sha256 "$writer_sha")
python3 integrations/soak09/install.py "${install_args[@]}"
```

Stop if the plan names an existing store or the wrong user, distro or writer. Once satisfied, use the same Ubuntu shell to apply the plan once and enable the service.

```bash
sudo --preserve-env=WSL_DISTRO_NAME,WSL_INTEROP python3 integrations/soak09/install.py "${install_args[@]}" --apply
sudo systemctl enable --now cortex-soak09-trial.service
```

Keep the reported store ID and installation manifest private. Open a new Ubuntu shell after apply so you have the new socket group. If you plan to index scanned PDFs, install Ubuntu's `poppler-utils` and `tesseract-ocr` packages.

### Add your first project

Open PowerShell in the Windows copy of the extracted package. Set `$client` to the Ubuntu username printed by `id -un` and `$workspace` to the Windows folder you will open in Codex. For the first trial, put one invented `runbook.md` there. Keep the extracted package outside that folder.

```powershell
$client = 'developer'
$workspace = 'C:\work\sample'
$base = @{schema='cortex.soak09.command.v1'; instance='trial'; distro='Ubuntu-24.04'; client_user=$client}
$doctor = $base.Clone()
$doctor.operation = 'doctor'
$doctor.parameters = @{}
$doctor | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath .\doctor-command.json -Encoding utf8
pwsh -NoProfile -File .\integrations\soak09\launch-client.ps1 -CommandFile .\doctor-command.json
```

Doctor should return your expected store identity. Then follow the [Windows project loop](../../integrations/soak09/README.md#windows-project-loop) to get `$project`, preview a small folder and review which files Cortex will retain. Use the corresponding Ubuntu path for the source, such as `/mnt/c/work/sample`, and keep the preview and plan outside that folder. Run `prepare`, then `add`, then `status`. Keep the saved add command and plan so you can retry the exact operation after a timeout.

## Connect Codex and review the hooks

In the same Windows PowerShell session, with `$client`, `$workspace` and `$project` set, stage a setup in a fresh directory. For a trial without new session capture, include `--no-retain` on the `stage-client.py` command before running it. Keep that directory after setup because the generated declarations refer to its absolute launcher paths.

Use the [updated staging script in the Windows/WSL ZIP](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-windows-wsl-x86_64.zip) (extract `integrations/soak09/stage-client.py`). Set `$sourceRoot` to the package or checkout containing that corrected script. The original Windows/WSL ZIP's staging script can generate a command that exits with code 1 when Codex runs it through PowerShell. The corrected `commandWindows` value starts with `&` followed by the quoted path to PowerShell.

```powershell
$sourceRoot = (Get-Location).Path
$stage = Join-Path $env:LOCALAPPDATA ('CortexSoak09-' + [guid]::NewGuid().ToString('N'))
python (Join-Path $sourceRoot 'integrations\soak09\stage-client.py') --instance trial --distro Ubuntu-24.04 `
  --client-user $client --project-id $project --host codex --profile native `
  --session-id trial-mcp --host-workspace-root $workspace --output-dir $stage
Get-Content (Join-Path $stage 'NEXT-STEPS.md')
Get-Content (Join-Path $stage 'binding-command.json')
```

Check the project ID, workspace and user in the generated files. Once the binding matches, apply it and inspect the MCP plan.

```powershell
pwsh -NoProfile -File (Join-Path $stage 'launch-client.ps1') -CommandFile (Join-Path $stage 'binding-command.json')
pwsh -NoProfile -File (Join-Path $stage 'launch-mcp.ps1') -CommandFile (Join-Path $stage 'mcp-command.json') -PlanOnly
```

Even with `--no-retain`, existing project imports and reports remain on disk. Codex can send retrieved text to its model provider. Keep customer information, credentials and private records out of the trial. Choose the exact Codex workspace folder when staging. Native hooks check the saved project binding before using the store.

1. Back up the Codex files you plan to change. The active Codex home is `CODEX_HOME` when set and normally `$HOME\.codex` on Windows. Review `codex-config.toml` from staging and merge the `cortex_soak09_trial` block into the active `config.toml`. Copy the two staged `cortex-soak09-*` Skill directories into the Codex home's `skills` directory if you want the guided workflows.
2. Review `codex-hooks.json` and its `hook-commands` files. Merge its Cortex groups into the active `hooks.json`, keeping other groups intact. If you already have the same six Cortex hooks for this workspace, replace their reviewed definitions to avoid duplicate runs. The generated Windows command should point to the staged launcher and matching event metadata.
3. Restart Codex, then open the bound workspace. In Codex Desktop, use **Settings → Hooks** to review and trust the six generated Cortex commands. In the Codex CLI, use `/hooks`. Codex may ask you to trust the workspace for project-scoped hooks. Repeat trust review after a command or handler changes. [Codex hook configuration and trust](https://developers.openai.com/codex/hooks)

| Hook | When it is used |
| --- | --- |
| `SessionStart` | Startup, resume, or after compaction. Can restore a bounded context capsule. |
| `UserPromptSubmit` | Before a prompt reaches the model. Can attach relevant, authorized context. |
| `PostToolUse` | After a matching tool event. The generated Codex matcher is `Bash`. |
| `Stop` | When the assistant turn finishes. Can checkpoint candidate observations. |
| `PreCompact` | Before manual or automatic compaction. Can preserve a continuity checkpoint. |
| `SessionEnd` | At session close. Can queue a close that the next session finishes. |

### Verify in Codex

- Ask Codex to use `cortex_soak_status` and compare the store ID it returns with the setup result. Ask it to use `cortex_soak_jobs` for the bound project, then find a distinctive phrase from one of the indexed files and show the source. New stores may have no active memories yet.
- Check that the six hooks are loaded and trusted in Codex. Start a new chat in the bound workspace and send a prompt about a known indexed file. To exercise the other events, use a supported terminal tool, let the turn finish, compact the chat, and close the session. The [daily-use guide](CORTEX_0_9_DAILY_USE.md#2-carry-a-decision-into-the-next-chat) explains how to check recall of a reviewed decision in a new chat.
- If Codex shows `cortex-soak09-context` and `cortex-soak09-project` in its Skills, try the context Skill for a scoped read and the project Skill for status or refresh.

## Everyday use and retention

- Ask for a source when using a recalled fact. Use memory **Search**, **Show** and **Why** for already accepted active memories. Treat captured observations as candidates until you review them.
- To update an indexed folder, run a fresh preview and use `refresh-prepare`, then `refresh`, with a new operation ID. Keep the exact command if you need to retry. [Project refresh walkthrough](../../integrations/soak09/README.md#windows-project-loop)
- Exclude credentials, private keys and files you do not intend to retain before adding a folder. Use the preview before each add or refresh. To restrict an already indexed source, use `cortex_soak_source_revoke`. Revocation restricts retrieval while the original remains in custody.
- For a read-focused trial, use a staging packet generated with `--no-retain`. `cortex_soak_controls` can quiet or disable the fixed MCP session. Native hooks track real Codex sessions. Set `CORTEX_HOOKS_DISABLE=1` in the environment that launches Codex and restart it to stop native hooks globally. Retention changes apply to subsequent activity. Review existing candidates and source retention separately.
- Review candidate memories offline as the dedicated writer with the selected service stopped. Start with the queue and preview before accepting a candidate or editing a retained memory. [Memory and Rules review](../../integrations/soak09/README.md#review-memories-and-rules)

## Troubleshooting and recovery

Run these checks on your own machine. Keep the database, logs, command files, store IDs and installation manifest private. No diagnostic upload is required.

### WSL or the service does not start

From Windows, check WSL before changing Cortex. If `/usr/bin/true` times out, diagnose the selected distro and let it start before retrying the Cortex launcher. [Microsoft WSL troubleshooting](https://learn.microsoft.com/en-us/windows/wsl/troubleshooting)

```powershell
wsl --list --verbose
wsl --distribution Ubuntu-24.04 --exec /usr/bin/true
wsl --distribution Ubuntu-24.04 --exec systemctl status cortex-soak09-trial.service --no-pager
```

The installer needs Windows interoperability from Ubuntu. If running `/mnt/c/Windows/System32/wsl.exe --list --quiet` from Ubuntu reports `Exec format error`, restore WSL interoperability before retrying the install plan. [WSL interoperability](https://wsl.dev/technical-documentation/interop/)

If WSL responds but the service is failing, inspect `sudo journalctl -u cortex-soak09-trial.service -n 50 --no-pager` in Ubuntu. After the service comes up, rerun the Windows `doctor-command.json` and verify that the store ID is the one you saved at install. If MCP still fails, check the active Codex config, staged paths and binding before changing any binaries. The original ZIP can reject tool calls carrying newer Codex MCP metadata. A matching pinned writer update containing the reconnect fixes is needed for that case.

### The store marker is rejected after a restart

The original ZIP checks the Linux device number, which WSL can change between boots. Preserve the store, installation manifest and service logs. Have the local operator verify the original filesystem, store identity and matching pinned writer update before restarting. Leave the SQLite database, event log and marker untouched by hand. Reinstalling the original ZIP against the existing path cannot repair the marker.

### Export and restore a protected store

Schedule an offline window so the writer can stop. In Ubuntu, stop only the selected service with `sudo systemctl stop cortex-soak09-trial.service`. As its dedicated writer, use the pinned binary under `/usr/local/libexec/cortex-soak09/instances/trial/` and inspect these commands before use.

```bash
writer=/usr/local/libexec/cortex-soak09/instances/trial/cortex
"$writer" broker soak-export --help
"$writer" broker soak-restore --help
"$writer" broker soak-recover --help
```

Use the export command with `--store-dir` for the installed store and `--destination` for a separate empty, private native-ext4 directory owned by the writer. Keep the complete bundle private. Test restore using `--bundle` and a new empty, private native-ext4 `--store-dir`. Keep the original and verify the restored result before changing any installation binding. If the service reported an interrupted operation, keep its original operation ID and use the applicable recovery route. `soak-recover` reconciles that operation. Restart the original service after a successful export if you are continuing on its store. [Protected profile operator notes in the Windows/WSL ZIP](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-windows-wsl-x86_64.zip) (extract `integrations/soak09/developer-notes.md`)
