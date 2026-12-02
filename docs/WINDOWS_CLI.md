# Cortex on Windows

Cortex gives local AI agents memory between coding chats. Start with one project decision you keep having to explain, then test whether a fresh chat can find it and tell you where it came from.

## Install the native CLI

Once Chocolatey approves the package, run this in an elevated PowerShell window. [Chocolatey package status](https://community.chocolatey.org/packages/cortex/0.9.0)

```powershell
choco install cortex --version=0.9.0 -y
cortex --version
```

The package downloads an x86-64 Windows ZIP and verifies its SHA-256. You can also download and verify the ZIP directly, then run its `cortex.exe` from the extracted folder. The native CLI uses a standalone store. For the protected project store and Windows-to-WSL hooks, use the separate R1 setup. [Native Windows downloads](https://github.com/0ryant/cortex-releases/releases/tag/cortex-v0.9.0-windows) · [Protected Windows/WSL setup](guides/CORTEX_0_9_USER_GUIDE.md)

The native CLI requires the x64 Visual C++ v14 Redistributable, version 14.51.36247 or later. Chocolatey declares this dependency. For a direct ZIP install, use the [Microsoft redistributable download](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-170).

## Connect Codex or Claude Code

1. Run `Get-Command cortex -All` and `cortex --version`. Use the verified 0.9.0 executable if you have older copies on PATH.
2. Run `cortex --print-config` and check which paths it will use. If you already use Cortex, set `CORTEX_DATA_DIR` to a fresh absolute directory for the trial and check any existing database and event-log overrides. Then run `cortex init` and `cortex doctor --strict` for that store.
3. Run one of the following commands and review the declaration it prints.

```powershell
cortex connect codex
cortex connect claude-code
```

Add the selected declaration to that agent's MCP configuration and restart or reload the agent. Give the MCP child the same store settings as the terminal. Open a new chat and ask it to check the Cortex connection. You can also generate a declaration with `cortex connect cursor` for Cursor.

## Get value on the first coding task

Create and review one specific, repeatable decision. For example, use a constraint from your runbook that a new chat would otherwise miss.

```powershell
cortex memory note "Run the staging health check before deploying" --source agent
```

Check the note against the runbook, then run `cortex memory accept MEMORY_ID` with the ID printed by the note command. In a fresh chat on the same store, try the following:

> Use Cortex to find our accepted decision about staging. Give me the memory ID and check the decision against our current runbook before suggesting a change.

For a terminal check, run `cortex memory search "staging health check" --explain`.

## Make it part of your workflow

- **At the start of a task**, ask for the most relevant existing decision or constraint before repeating context.
- **Before a change**, ask the agent to compare recalled guidance with the current source and flag any difference.
- **At a handoff**, keep one durable decision with its scope and rationale. Review agent-written candidates before using them in later chats.
- **When a decision changes**, correct the old memory with the new evidence so later chats get current guidance.

The store is local. Your agent can send returned context to its configured model, so choose notes and sources according to your team's data rules. Start with one project that has frequent handoffs and track whether people recover the right detail faster. [Standalone quickstart](QUICKSTART.md) · [Report an issue](https://github.com/0ryant/cortex-releases/issues)
