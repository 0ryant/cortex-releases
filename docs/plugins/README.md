# Cortex by Algol

**Four weeks away from a project. One question to pick it up again.**

> In ws-checkout, what did we decide about retries after a payment timeout?

The code has moved on. You remember a discussion about duplicate charges,
but the decision is somewhere in a month of work. Cortex can bring back
the recorded decision, identify the event behind it and tell you what to
check before changing the code. If the evidence no longer qualifies,
the plugin can say it could not verify an answer.

Use the same store when you move between ChatGPT on Windows, Codex and
Claude Code. Choose what to save. A note the assistant writes stays a
candidate for review, with its origin preserved.

## What our research runs measured

| Task | Best full-set result | What stands out |
| --- | ---: | --- |
| LongMemEval-S | **98.4%** | All 72 questions about facts that changed and all 30 unanswerable questions handled correctly |
| LongMemEval-M | **95.4%** | 477 correct answers across longer histories |
| LoCoMo, categories 1–4 | **96.2%** | 96.8% on the reserved questions, with 97.1% on a separate adversarial exercise |
| LongMemEval-V2 Small | **89.6%** | 404 of 451, mean memory query 4.16 seconds, +23.44 LAFS gain |
| LongMemEval-V2 Medium | **87.1%** | 393 of 451, mean memory query 4.67 seconds, +24.08 LAFS gain |

Cortex's research pipelines used specific models and judges, and some
questions were familiar. A stricter LoCoMo judge gave 90.4%. Neither
V2 run had an official rank at the time of writing. The plugins have
no measured accuracy score. [Read the results and methods](BENCHMARKS.md).

## Try it with a project

These instructions are for **0.9.4**. Directory availability depends on
each provider's review. Use a disposable store for testing. Only connect
a current store you can share with the app and its model provider.

1. **Choose a store.** The Windows x64 ChatGPT and Codex package includes
   the server. Claude Code needs a matching Cortex 0.9.4 executable on
   its path. Start with the setup instructions in the package. An ordinary
   store is plaintext. The optional encrypted vault needs a separate key.
   Keep the key outside chat, the plugin, its data folder and the store.
2. **Resume a decision.** Ask about a specific decision in a named
   workspace. Cortex selects a reference and checks it again before
   showing the decision. Check the memory ID and source event against
   today's project. A new empty store has no decisions to recall.
3. **Inspect a citation.** Give the workspace, object ID, version and,
   if known, passage number. Ask which words support the claim. Only
   sources marked public in Cortex are eligible for this tool. A decision
   event alone is insufficient to identify a document passage.
4. **Save a candidate.** Ask explicitly to save one short decision or
   open question for review. Keep its ID. Review it separately in
   Cortex. An approved assistant note keeps its original authorship.

In Claude Code use `/cortex:resume`, `/cortex:inspect` and `/cortex:note`.
In a local ChatGPT or Codex thread, mention Cortex and use ordinary language.
The connection check only tests access to a store. A workspace name filters
records and cannot authenticate a user. Disconnect the plugin to stop
the server. Review local and provider data retention separately.

## Help

**Algol receives no project data or usage analytics from these plugins.**
Check the following on your own computer. There is no need to upload a log
or send a report.

| Symptom | What to check locally |
| --- | --- |
| Missing tools | Use a local thread. Verify the plugin is enabled and the matching executable starts. Recheck the explicit store selection and restart. |
| No answer | Check the workspace and the original source. A short, scoped owner note can appear as an operator assertion without attestation. Approving an assistant note leaves its origin unchanged. |
| Missing passage | Supply an imported public document ID and exact version. Recorded website pages, private files and unavailable versions stay out of this workflow. |
| Repeated note | Check whether the returned ID matches the earlier candidate. Duplicate requests can return the same ID. |
| Vault locked | Check the configured identity and its location on your device. Keep it outside the plugin and store. Never paste it in chat. |

Still stuck? [Search or open a GitHub issue](https://github.com/0ryant/cortex-releases/issues).
Issues and usernames are public. Share only versions and steps with
invented data. Keep customer details, documents and logs off GitHub.
For private security or privacy matters, see the
[contact policy](PRIVACY.md#optional-contact-outside-the-plugin).

[Privacy policy](PRIVACY.md) · [Terms of service](TERMS.md) ·
[Benchmark results](BENCHMARKS.md) · [Software licence](../../LICENSE)
