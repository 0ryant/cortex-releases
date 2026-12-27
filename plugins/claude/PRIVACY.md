# Cortex plugin privacy policy

**Cortex 0.9.3 · 27 December 2026**

Published by Algol and maintained by Ryan Tilcock.

**The Cortex plugins do not send your project data or usage analytics to
Algol.** No Algol account, hosted store, analytics service or customer
registration is required. The store runs on your computer. Your AI app
can send tool inputs and results to its provider. Before connecting a store, check that you can share its
contents with the app, model provider and anyone who can see the conversation.

This policy covers the Cortex plugins for ChatGPT desktop, Codex and
Claude Code. Other Cortex profiles and services have different capabilities.

## What happens when you connect

The app starts a local Cortex process using the bundled Windows executable
for ChatGPT and Codex, or the installed executable for Claude Code. The
process inherits the environment the app supplies and opens the store you
select. Cortex communicates with the app through local input and output.
The plugin runs without an Algol account or an Algol cloud service.

| Action | Information used and returned |
| --- | --- |
| Check the connection | Cortex returns counts across the store, including stale and quarantined records. |
| Resume work | A short question and workspace can identify a relevant claim. The app may receive its text, identifiers, validity status and evidence references. |
| Inspect a citation | The workspace, document ID, version and passage selection identify a source marked public in Cortex. Recorded web pages are excluded. The app can receive an outline, excerpts and their locations. |
| Save a note | The app supplies a claim of up to 600 characters, workspace, tags and optional status information. Cortex records a new candidate with an ID, timestamp, session reference and review status. It can return the text, ID and status of a new or existing record. |

The first three actions do not save your question as a memory. The note
workflow calls for an explicit request. A connected app can invoke the
write tool without a second prompt from Cortex. Check app permissions
before enabling it.

Project text can identify people. Keep names, sensitive records, payment
card data, health information, government IDs, passwords and keys out of
requests, sources and notes. Filters can miss sensitive content. These
plugins do not target children under 13. Follow your app's age and parental
permission rules.

## Who can see it

- **Your app and provider.** Tool inputs, results and errors may enter a
  conversation, logs or a shared workspace. The app or its provider may
  process them outside your country. Check your organisation's settings,
  provider agreement and the applicable [OpenAI privacy policy](https://openai.com/policies/privacy-policy/)
  or [Anthropic privacy policy](https://www.anthropic.com/legal/privacy)
  for retention, training choices and deletion.
- **People with access to your device or store.** Workspace tags filter
  searches. They cannot separate users securely. Anyone controlling the
  running app may be able to read returned text or write a candidate.
- **Algol.** The four plugin tools do not send Algol your queries, store,
  results or usage analytics. The plugin has no background chat capture,
  advertising or user profiling. It cannot call a briefing provider or
  approve its own notes.

## What stays and how to remove it

**Project records.** Saving adds the note text and metadata to a local
database and an append-only event log before anyone reviews it. The
plugin has no automatic expiry or individual erasure tool. Records can remain until the
store owner removes the data. Rejecting a note or revoking a source can
leave earlier audit records intact. A separate copy of a store keeps its
own permission snapshot. Revocations do not automatically reach copies or retract
material already sent.

**Local files.** Ordinary stores and backups are plaintext. An optional
vault encrypts the database and event log. The local process uses your
configured identity file or, where supported, a local tsafe command to open
it. Keep keys and key tools outside the store, plugin and plugin data
folder. Never send a key in chat.
Connection settings can contain private file paths. Local status files can
contain the process ID, version, start time, paths and a client label even
when using a vault. A clean shutdown removes the per-process files. A crash
can leave them behind. Your app may retain diagnostics, including paths
and errors, under its own settings.

**Your choices.** Check the workspace and wording before saving. Use the
app's tool permissions to limit access where available. To stop access,
disable the plugin and close connected sessions. Removing the plugin can
remove its connection file while leaving the store, ledger and backups
intact. Ask the store owner to review, correct, export or remove data and
manage copies separately. Use the app's controls for chat history.

## Optional contact outside the plugin

You can use Cortex without contacting Algol. The setup and troubleshooting
instructions work without sending a report. There is no support form,
automatic log upload, crash reporting to Algol or background collection
of chat history. Opening a documentation link takes you to GitHub, which
handles visits under its [privacy statement](https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement).

**Ordinary support uses [GitHub Issues](https://github.com/0ryant/cortex-releases/issues).**
Search existing answers first. Anyone can read issues in this public
repository, including your GitHub username and what you post. The
maintainer can receive notifications. Closing an issue does not remove
the post. Use a fictional example only. Do not include customer records,
personal details, project content, screenshots, logs or security reports.
Algol uses the issue to answer questions or improve the software.

**For confidential privacy or security matters only**, the publisher contact is
[ryan@algol.cc](mailto:ryan@algol.cc). Do not send customer information,
project text, identifying examples, files, logs, credentials or screenshots.
Use a fictional example. Email is optional and separate from the plugin.
If you choose to email, Algol and its mail provider receive your address
and message. Algol uses that correspondence to respond, handle security
issues or meet legal obligations and retains it only as long as needed
for those purposes.

Depending on where you live, you may have rights to access, correct,
delete, transfer, restrict or object to processing of your data, withdraw
consent where relevant or complain to a data protection authority. Contact
Algol about correspondence. The maintainer cannot access your device or
erase a provider's records through the plugin.
