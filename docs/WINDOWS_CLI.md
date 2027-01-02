# Cortex on Windows

Use this guide for **standalone Cortex 0.9.0 on Windows x64**. Try an invented release decision, then see if your next chat can find it.

The native ZIP includes the CLI and MCP server. For 0.9.4, which adds the plugins and an optional encrypted vault, use the [0.9.4 guide](CORTEX_0_9_4.md). The 0.9.0 store is plaintext. Choose a private, encrypted location.

## Install the native CLI

**Already use Cortex?** Use a separately extracted Windows ZIP and follow the [side-by-side pilot](QUICKSTART.md#side-by-side-pilot-for-an-existing-installation) before opening a store. Keep your existing executable and agent settings on their original paths.

For a first installation, download the ZIP and its checksum from [Native Windows downloads](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.0-windows). In PowerShell, replace the sample path with your downloaded archive.

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath 'C:\Downloads\cortex-archive.zip'
```

Compare the full hash with the checksum for that filename. Stop on a mismatch. Extract the verified ZIP into its own directory. When running from that directory, use `.\cortex.exe` wherever this page shows `cortex`. In a [side-by-side pilot](QUICKSTART.md#side-by-side-pilot-for-an-existing-installation), use `cortex09`.

**Install with Chocolatey.** [Cortex 0.9.0](https://community.chocolatey.org/packages/cortex/0.9.0) was approved on 4 December 2026. For a first installation, open an elevated PowerShell window. The package downloads the same unsigned x64 executable from the pinned Windows release and checks the archive's SHA-256 before extraction.

```powershell
choco install cortex --version=0.9.0 -y
```

Open a fresh, non-elevated PowerShell window. Check where Chocolatey put the `cortex` command and verify the version before opening any data.

```powershell
Get-Command cortex -All
cortex --version
```

Expect `0.9.0`. If an older executable wins on PATH, stop and follow the side-by-side instructions above. Chocolatey leaves store setup and client connections to you. For a dedicated writer in WSL and the R1 Codex hooks, follow [Protected Windows/WSL setup](guides/CORTEX_0_9_USER_GUIDE.md).

The same prerequisite applies to both Windows options. The native CLI requires the x64 Visual C++ v14 Redistributable, version 14.51.36247 or later. Chocolatey declares this dependency. For a direct ZIP install, use the [Microsoft redistributable download](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-170).

## Connect Codex or Claude Code

1. Confirm the chosen executable reports `0.9.0`. For the ZIP, run `.\cortex.exe --version` from the extracted folder.
2. Run the selected executable with `--print-config` and verify that `data_dir`, `db_path` and `event_log_path` point to fresh locations. If you set `CORTEX_CONFIG`, also check its path under `env`. Then use that same executable for `init` and `doctor --strict`.
3. Choose the command for your client. These examples use a PATH installation.

```powershell
cortex connect codex
cortex connect claude-code
```

These commands print the MCP settings. Review the selected block. For a pilot, pin the new executable's absolute path and the four fresh paths from the side-by-side steps in the MCP declaration. The generated block does not include your shell environment. Give the trial server a distinct name. Keep existing Cortex hooks and MCP entries bound to their original executable and store. Merge the reviewed block into the host configuration and restart the client. Open a fresh chat and verify that it connects to the pilot store. You can also generate a declaration with `cortex connect cursor` for Cursor.

## Get value on the first coding task

Use a made-up runbook where a health check blocks a staging deployment. Try the review workflow with these commands.

```powershell
cortex memory note "Run the staging health check before deploying" --source agent
cortex memory list --status candidate
```

Check the note against the runbook, then run `cortex memory accept MEMORY_ID` with the ID of your candidate. Open a fresh chat on the same store.

> Use Cortex to find our accepted decision about staging. Give me the memory ID and check the decision against our current runbook before suggesting a change.

For a terminal check, run `cortex memory search "staging health check" --explain` and compare the returned ID with the one you accepted. Use `cortex why memory MEMORY_ID` to inspect eligibility. If only the terminal finds it, compare your MCP launch settings with the verified paths before adding another note.

## Make it part of your workflow

- **At the start of a task**, ask for the most relevant existing decision or constraint before repeating context.
- **Before a change**, ask the agent to compare recalled guidance with the current source and flag any difference.
- **At a handoff**, keep one durable decision with its scope and rationale. Review agent-written candidates before using them in later chats.
- **When a decision changes**, correct the old memory with the new evidence so later chats get current guidance.

The store is local. Your agent can send returned context to its configured model, so choose notes and sources according to your team's data rules. Start with one project that has frequent handoffs and track whether people recover the right detail faster. [Standalone quickstart](QUICKSTART.md) · [Browse public issues](https://github.com/0ryant/cortex-releases/issues)

Keep support checks local. Public issues expose account names and content. Use only invented examples. Keep logs, configurations, project files, paths and personal data private.
