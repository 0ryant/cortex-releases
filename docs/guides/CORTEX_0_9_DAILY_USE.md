# Get value from Cortex 0.9.0

Cortex helps your AI agent start a new chat with useful project context. Start with one recurring job where you regularly repeat a decision, a constraint, or the next step. A release handoff, a code review, or an incident follow-up is a good first trial.

This guide uses the protected Windows/WSL profile with Codex. Ask your pilot contact for the supported setup package and use the [0.9.0 setup guide](CORTEX_0_9_USER_GUIDE.md) to connect a fresh project. For the standalone CLI, start with the [quickstart](../QUICKSTART.md).

## 1. Get one useful answer from a project source

1. Choose a small folder you can index, such as one maintained runbook and a few reviewed decision records. Preview the folder before adding it. Keep credentials and material outside the trial scope out of the selected folder.
2. In a fresh Codex chat in the bound workspace, ask Codex to use `cortex_soak_status` and compare the returned store ID with the one from setup. If you just added documents, ask it to check `cortex_soak_jobs` for that project.
3. Ask a question you can verify from a file in the folder. Use a term from the file and leave the answer out of the prompt.

> Use the Cortex project context tool. What check must pass before we deploy to staging? Show me the indexed file and the passage you relied on. Tell me if Cortex finds no eligible source.

Open the cited file and check the passage before relying on the answer. If the question misses, check the workspace binding and extraction jobs, then retry with a distinctive term from the current source.

## 2. Carry a decision into the next chat

During a real task, make one reusable decision explicit. Include what you decided, why, where it applies, and when it should be revisited. Write it in the project's approved source if other people need it as well.

> We decided to keep the staging health check ahead of the deploy step because it catches a bad service start. This applies to the staging release job. Revisit it when that job changes.

With native capture enabled, finish and close the chat normally. After the close completes, ask the operator to look for a candidate and check it against the source. Keep durable decisions with a clear scope and source. The protected profile uses a separate offline review with the dedicated writer and its service stopped. If the queue has no matching candidate, keep the decision in the approved project source and check the hook setup and capture settings. [Memory review steps](../../integrations/soak09/README.md#review-memories-and-rules)

Open a new chat in the same bound workspace after the operator accepts the candidate and restores the service.

> Use Cortex memory to find the accepted decision about the staging release job. What did we choose and why? Show the memory's source and flag anything I should confirm.

A match from project files checks source recall. To check durable memory, look for the reviewed decision in the Cortex memory result and compare it with the approved source. A new or empty store can still answer from indexed files while its accepted memory set is empty.

## 3. Use it at the moments that save time

| Moment | Prompt to try |
| --- | --- |
| Start a new chat | “What decision and open question matter for this task? Use Cortex and show the sources.” |
| Before a consequential change | “Find any current project constraint that applies before we change the staging job. Show where it comes from.” |
| When a fact changed | “Show why Cortex recalled this. Check it against the current runbook and identify what needs correction.” |
| End a useful chat | “Summarize the decision, its rationale, the source, and the next verification step.” |

Keep process rules and handoff facts short enough to review. Refresh the indexed folder when files change. Ask the operator to correct a superseded memory rather than adding a second competing version.

## 4. Choose what Cortex can retain

Use the approved source folder and keep the trial store separate from existing Cortex stores. For an authorized read-only trial, use the setup generated with `--no-retain` to suppress Cortex capture. The fixed MCP session controls and native Codex hooks have separate scopes. Follow the setup guide for the matching control, or set `CORTEX_HOOKS_DISABLE=1` in the environment that launches Codex and restart it to stop native hooks.

Cortex stores project data locally in this profile. Codex can pass returned context to its configured model. Apply your team's rules when selecting files or prompting with customer material. For a source that should no longer be retrievable, ask the operator about source-index revocation and the custody of the retained original. [Retention and recovery](CORTEX_0_9_USER_GUIDE.md#everyday-use-and-retention)

## Decide whether to keep it enabled

For your next three handoffs, note whether Cortex found the right source, how much time it saved, and any stale or missing answer. Keep the sources and prompts that work. Narrow the indexed folder or fix outdated decisions where the same misses recur. Send your pilot contact the client version, relevant source path if approved, and the expected result for a repeatable problem.
