# Cortex 0.9.0 standalone quickstart

Use this guide for the standalone CLI. For the protected Windows/WSL profile and Codex hooks, follow the [0.9.0 setup guide](guides/CORTEX_0_9_USER_GUIDE.md).

## 1. Install and check your store

Install from [crates.io](https://crates.io/crates/crtx/0.9.0) with Rust 1.98 or later, a native C/C++ toolchain, and CMake.

```bash
cargo install crtx --version 0.9.0 --locked
cortex --version
cortex --print-config
```

Confirm the version is `0.9.0`. If you already use Cortex, select a fresh configuration and data directory for this trial. Check those paths in the printed config before initializing. For a fresh store, set `CORTEX_DATA_DIR` to a new absolute directory. Review any `CORTEX_DB_PATH` and `CORTEX_EVENT_LOG_PATH` overrides before continuing.

```bash
cortex init
cortex doctor --strict
```

## 2. Connect an agent

```bash
cortex connect codex
```

Use `claude-code` or `cursor` instead of `codex` for those hosts. Add the
printed native configuration to the host, then restart it. If you used a custom store path in the terminal, make sure the MCP server starts with the same store settings.

## 3. Remember

Start by reviewing one candidate in the terminal. Use a harmless, real decision you can verify. For example:

```bash
cortex memory note "Run the staging health check before deploying" --source agent
```

Check the decision against your project source, then run `cortex memory accept MEMORY_ID` with the ID the note returned. Review only candidates you want Cortex to recall later.

## 4. Recall

In a later session, ask:

> Use Cortex to find what we decided about staging. Show me the memory you used.

To search directly:

```bash
cortex memory search "staging health check" --explain
```

## 5. Inspect or correct

Ask the agent why a memory appeared, correct it, or revoke it. The equivalent
operator commands are under `cortex memory` and `cortex why`.

Run this after upgrades, migration, or restore:

```bash
cortex doctor --strict
```

For the protected Windows/WSL profile, use the [0.9.0 setup guide](guides/CORTEX_0_9_USER_GUIDE.md).
