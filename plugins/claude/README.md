# Cortex for Claude Code

![Cortex](cortex.png)

Pick up a project after a long break. Ask which decision the team recorded,
inspect the passage behind a citation, or leave one concise note for the next
review. Cortex runs on your computer. Claude sees the results it requests.
Use a store you are comfortable sharing with your Claude session.

## Four weeks away. One question back.

“When does our orchid freight label expire?” Give Cortex the workspace and
it can return a recorded decision with the event behind it. If the evidence
is missing, you get a gap to investigate. Your next tool can use the same
local store.

On the public OmniMemEval suite, Cortex with Claude Opus 5.6 answering scored
**99.60% on LongMemEval-S**, **97.34% on LoCoMo** and **90.25% on HaluMem
Medium**. We ran these ourselves with an earlier 0.9.3 build, partly on familiar
questions, and [the submission](https://github.com/MemTensor/OmniMemEval/pull/52) is still under review. See the [scorecards](https://github.com/0ryant/cortex-releases/blob/main/docs/plugins/BENCHMARKS.md)
for the readers, judges, held-out results and LongMemEval-V2 runs.
Plugin results depend on your store and host.

[Terms](https://github.com/0ryant/cortex-releases/blob/main/docs/plugins/TERMS.md) ·
[Self-service help](https://github.com/0ryant/cortex-releases/blob/main/docs/plugins/README.md#help)

## Before enabling

You need **Cortex CLI 0.9.4**, installed separately, on the path seen by
Claude Code. This plugin does not install the CLI or a model. Check that
`cortex --version` identifies the intended build and that
`cortex serve --help` lists the `plugin` profile. Use a verified binary from
[Cortex releases](https://github.com/0ryant/cortex-releases) or a matching
source build. An earlier release does not satisfy this prerequisite.

Back up an existing store before upgrading. For a first trial, set
`CORTEX_DATA_DIR` to an empty, private directory and run `cortex init` in
the shell you will use to start Claude Code. This isolates the trial from
your usual store. Avoid running two Cortex servers on the same store.

For a single session with this folder, run `claude --plugin-dir ./plugins/claude`
from the checkout root. In Claude Code, check `/mcp` for this plugin's
Cortex connection. Enabling the plugin starts `cortex serve --profile plugin`
over local standard input and output. If it cannot connect, check the binary
path, version and data directory in the launching shell, then restart Claude
Code. A web chat alone cannot launch this local server.

## Separate encrypted store

The trial above is plaintext. For a separate encrypted store, create it with `cortex vault create` and configure the launching host with `CORTEX_PLUGIN_VAULT` and a supported identity source. Check the host inherits those settings before saving real data. Without protected settings, set an absolute `CORTEX_DATA_DIR` for an ordinary initialized store. Missing selection is refused. Use `cortex vault review` and `cortex vault accept` only in a private terminal. Never give a key or an approval to the chat.

## Three ways to use it

| Command | Example | Result |
| --- | --- | --- |
| `/cortex:resume` | `ws-checkout Why do retries reuse the payment key?` | One rechecked memory, its source reference and a next check, or a clear gap. |
| `/cortex:inspect` | `ws-checkout obj-example 3 2` | The current public passage at ordinal 2 of version 3, or an unavailable citation. Use an actual object ID from your source import. |
| `/cortex:note` | `ws-checkout Save the decision to reuse the payment key on retries.` | A local candidate for separate review, or the status of an existing duplicate. |

New stores have no decisions. A candidate will stay out of ordinary recall
until an operator accepts it. Check the cited source before acting on a
decision. Workspace IDs narrow the request and do not authenticate a user.

The plugin can write a candidate. The skills never need an approval
token. Never paste one into chat. See [Privacy and data handling](PRIVACY.md)
before sharing sensitive project data. To disconnect, disable the plugin in
Claude Code. Your Cortex files remain in place.

[Help](https://github.com/0ryant/cortex-releases/blob/main/docs/plugins/README.md#help) · [License](LICENSE)

For general support, [search or open an issue](https://github.com/0ryant/cortex-releases/issues).
Your username and issue will be public. Use a fictional example.
Never post personal details, customer data, screenshots, logs or security
reports. See [Privacy](PRIVACY.md) for confidential security and privacy contact.

## What can be recalled

Resume checks the named workspace for a current decision. To try it,
choose **one** command for the store your plugin uses. Use fictional text
because a shell may keep the command in its history.

For an initialized ordinary store, run this in its environment.

```text
cortex memory note --source operator --domain workspace:ws-checkout -- "Retries reuse the payment key because the gateway deduplicates charges by key."
```

For an encrypted store, use the same vault and identity settings as the plugin.

```text
cortex vault note --source operator --domain workspace:ws-checkout -- "Retries reuse the payment key because the gateway deduplicates charges by key."
```

Ask Resume in `ws-checkout`, “Why do retries reuse the payment key?”
Keep the decision on one line of at most 220 characters. The result is
**operator-asserted** and has no independent attestation. Anyone with the
same local CLI access could make that assertion. Approving a plugin note
does not turn it into an owner statement. Private High notes stay hidden.

You can also import a trusted local backup with
`cortex vault create --from-backup`. The import supports current backups
without Rules. A copied store does not receive later changes or revocations
from the original. Keep it private and check the source before acting.
