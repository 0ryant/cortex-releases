# Get value from Cortex 0.9.0

Try a release handoff with a made-up runbook. You will check whether a new chat can recover a source, distinguish a reviewed decision from a draft and notice when the source changes.

Use the [0.9.0 setup guide](CORTEX_0_9_USER_GUIDE.md) for a fresh Windows/WSL R1 project with Codex. For the standalone CLI, start with the [quickstart](../QUICKSTART.md). The [0.9.3 plugin and vault preview](../plugins/README.md) is a separate, unpublished workflow. R1 isolates the writer account. Its store and reports are plaintext, so use private, encrypted storage.

## 1. Get one useful answer from a project source

1. Make a folder containing only `runbook.md`. Try the sentence “The staging release requires a successful health check before deployment.” [Preview the folder and add it](../../integrations/soak09/README.md#windows-project-loop) only after checking that the preview lists the intended file.
2. In a fresh Codex chat in the bound workspace, ask Codex to use `cortex_soak_status` and compare the returned store ID with the one from setup. If you just added documents, ask it to check `cortex_soak_jobs` for that project.
3. Ask a question you can verify from a file in the folder. Use a term from the file and leave the answer out of the prompt.

> Use `cortex_soak_context` for this project. What check must pass before we deploy to staging? Show me the indexed file and the passage you relied on. Tell me if Cortex finds no eligible source.

Open the cited file and check the passage before relying on the answer. If the question misses, check the workspace binding and extraction jobs, then retry with a distinctive term from the current source.

## 2. Carry a decision into the next chat

Add the reason and scope during the chat. Keep the reason out of `runbook.md` for this exercise so you can tell which source supplied it.

> We decided to keep the staging health check ahead of the deploy step because it catches a bad service start. This applies to the staging release job. Revisit it when that job changes.

With native capture enabled, finish and close the chat normally. After the close completes, ask the operator to look for a candidate and check it against the source. Keep durable decisions with a clear scope and source. The protected profile uses a separate offline review with the dedicated writer and its service stopped. If the queue has no matching candidate, keep the decision in the approved project source and check the hook setup and capture settings. [Memory review steps](../../integrations/soak09/README.md#review-memories-and-rules)

Open a new chat in the same bound workspace after the operator accepts the candidate and restores the service.

> Use `cortex_soak_memory` to find the accepted decision about the staging release job. What did we choose and why? Show the memory's source and flag anything I should confirm.

A match from project files checks source recall. To check durable memory, look for the reviewed decision in the Cortex memory result and compare it with the approved source. If the agent cites only `runbook.md`, it should report that the reason is missing. A plausible guess earns no credit.

## 3. Use it at the moments that save time

| Moment | Prompt to try |
| --- | --- |
| Start a new chat | “What decision and open question matter for this task? Use Cortex and show the sources.” |
| Before a consequential change | “Find any current project constraint that applies before we change the staging job. Show where it comes from.” |
| When a fact changed | “Show why Cortex recalled this. Check it against the current runbook and identify what needs correction.” |
| End a useful chat | “Summarize the decision, its rationale, the source, and the next verification step.” |

**Try changing a fact.** Edit the example runbook to require a smoke test before staging. Refresh the index, then ask the assistant to compare the current file with the accepted decision. Look for both sources and an explicit conflict. Have the operator review the old memory before relying on it again.

## 4. Choose what Cortex can retain

Use the approved source folder and keep the trial store separate from existing Cortex stores. For a trial focused on reading, use the setup generated with `--no-retain` to suppress new session capture. This does not remove indexed files, local reports or earlier notes. The fixed MCP session controls and native Codex hooks have separate scopes. Follow the setup guide for the matching control, or set `CORTEX_HOOKS_DISABLE=1` in the environment that launches Codex and restart it to stop native hooks.

Cortex stores project data locally in this profile. Codex can pass returned context to its configured model. Keep customer information, credentials and private material out of this exercise. For a source that should no longer be retrievable, ask the operator about source-index revocation and the custody of the retained original. [Retention and recovery](CORTEX_0_9_USER_GUIDE.md#everyday-use-and-retention)

## Decide whether to keep it enabled

Keep a private scorecard for three handoffs. Compare the time it took with looking up the answer yourself.

| Check | Pass condition |
| --- | --- |
| Source | The cited passage supports the answer. |
| Decision | The accepted ID matches and the reason is grounded in that memory. |
| Change | The assistant notices the updated runbook and flags the disagreement. |

For a miss, check the store ID, job status and review queue locally. No report or upload is required. Keep source paths, logs and project data private.
