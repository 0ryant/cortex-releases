# Cortex 0.9 experimental soak

These steps are for the **0.9.0 R1 Windows/WSL kit**. Start with the [customer setup guide](../../docs/guides/CORTEX_0_9_USER_GUIDE.md). Use the matching extracted kit on Windows and Ubuntu. The public documentation repository contains instructions only for this integration.

Use a **new** store on Ubuntu under WSL2. Existing Cortex data stays separate. A dedicated account controls writes. Files, reports and backups remain plaintext, so use private, encrypted storage. The [0.9.3 plugin and vault preview](../../docs/plugins/README.md) requires a separate build.

For scanned PDFs, install Ubuntu's `poppler-utils` and `tesseract-ocr` packages first. The worker uses `/usr/bin/pdftoppm` and `/usr/bin/tesseract`; missing engines leave an explicit retryable extraction result.

## Install and start

Skip this section if you already installed the trial service using the setup guide. Otherwise, work inside the selected WSL distro. Replace `pilotuser`, the writer path and `<SHA256>` with your Linux username, the verified R1 writer's absolute path and the exact hash from `soak09-manifest.json`.

```bash
python3 integrations/soak09/install.py --instance trial --distro Ubuntu-24.04 --client-user pilotuser --writer-binary /absolute/reviewed/cortex --writer-sha256 '<SHA256>'
```

Review the proposed account, paths and hash. Apply once to a fresh instance only.

```bash
sudo --preserve-env=WSL_DISTRO_NAME,WSL_INTEROP python3 integrations/soak09/install.py --instance trial --distro Ubuntu-24.04 --client-user pilotuser --writer-binary /absolute/reviewed/cortex --writer-sha256 '<SHA256>' --apply
sudo systemctl start cortex-soak09-trial.service
```

Apply creates a fresh non-login writer, socket group and store. The final command starts the service. Keep the reported logical store ID and manifest private. Reopen Ubuntu to pick up socket group membership. An executable without `broker soak-init` refuses before installation.

To restart this selected instance automatically when WSL wakes, use `sudo systemctl enable --now cortex-soak09-trial.service` in place of the final start command.

## Windows project loop

In a dedicated PowerShell 7.4 or later session, work in the extracted Windows kit. Keep this directory and your reports **outside the folder being indexed**. Run the [doctor check](../../docs/guides/CORTEX_0_9_USER_GUIDE.md#add-your-first-project) and confirm the expected store ID first. Use the same `$client`, `$workspace`, distro and instance throughout.

**1. Create the project ID.** The example assumes an Ubuntu account named `developer` whose home is `/home/developer`, and a Windows workspace at `C:\work\sample`. Change these values together. Use a new report directory for each trial.

```powershell
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$client = 'developer'
$workspace = 'C:\work\sample'
$source = '/mnt/c/work/sample'
$reports = "/home/$client/cortex-soak-" + [guid]::NewGuid().ToString('N')
$wsl = Join-Path $env:WINDIR 'System32/wsl.exe'
& $wsl --distribution Ubuntu-24.04 --user $client --exec /usr/bin/mkdir --mode=700 $reports
$launcher = 'integrations/soak09/launch-client.ps1'
$base = @{schema='cortex.soak09.command.v1'; instance='trial'; distro='Ubuntu-24.04'; client_user=$client}
function Save-SoakCommand($value, $file) {
    if (Test-Path -LiteralPath $file) { throw "Keep the previous request. Choose a new filename for $file." }
    $value | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $file -Encoding utf8
}
$new = $base.Clone()
$new.operation = 'new-id'
$new.parameters = @{}
Save-SoakCommand $new new-id.json
$project = (pwsh -NoProfile -File $launcher -CommandFile new-id.json | ConvertFrom-Json).project_id
if (-not $project) { throw 'No project ID returned.' }
$project
```

**2. Review the source list.** Begin with one synthetic runbook. `-PlanOnly` prints the launch plan. The next call creates the preview report, which the last command displays locally.

```powershell
$preview = $base.Clone()
$preview.operation = 'preview'
$preview.parameters = @{source=$source; project_id=$project; kind='directory'}
$preview.output_file = "$reports/preview.json"
Save-SoakCommand $preview preview-command.json
pwsh -NoProfile -File $launcher -CommandFile preview-command.json -PlanOnly
pwsh -NoProfile -File $launcher -CommandFile preview-command.json
& $wsl --distribution Ubuntu-24.04 --user $client --exec /usr/bin/cat $preview.output_file
```

**3. Prepare the import.** Stop if the preview includes unintended files, credentials or private information. Narrow the folder and repeat the preview with fresh filenames. Once satisfied, prepare and read the plan.

```powershell
$prepare = $base.Clone()
$prepare.operation = 'prepare'
$prepare.parameters = @{preview_report=$preview.output_file}
$prepare.output_file = "$reports/plan.json"
Save-SoakCommand $prepare prepare-command.json
pwsh -NoProfile -File $launcher -CommandFile prepare-command.json
& $wsl --distribution Ubuntu-24.04 --user $client --exec /usr/bin/cat $prepare.output_file
```

**4. Import and check.** Continue only when the project and intended contents match the plan. The `add` operation retains project data. Keep the project ID, plan and saved command files private.

```powershell
$add = $base.Clone()
$add.operation = 'add'
$add.parameters = @{plan=$prepare.output_file; operation_id=('op-'+[guid]::NewGuid().ToString('N'))}
Save-SoakCommand $add add-command.json
pwsh -NoProfile -File $launcher -CommandFile add-command.json

$status = $base.Clone()
$status.operation = 'status'
$status.parameters = @{project_id=$project}
Save-SoakCommand $status status-command.json
pwsh -NoProfile -File $launcher -CommandFile status-command.json
```

Confirm the reported project ID. Return to [Connect Codex and review the hooks](../../docs/guides/CORTEX_0_9_USER_GUIDE.md#connect-codex-and-review-the-hooks) in the same shell, or see the staging details below.

`output_file` saves successful JSON inside WSL as the ordinary client. It needs a client-owned parent directory with mode `0700` and a fresh filename. The launcher writes up to 8 MiB atomically with mode `0600` and refuses to overwrite existing files. `no_retain: true` suppresses output files.

**Timeout during import.** Retry with `pwsh -NoProfile -File $launcher -CommandFile add-command.json`. Keep the exact plan and operation ID. The CLI checks the recorded outcome before recapturing source. If an optional `output_file` already holds a receipt, omit only that field on retry.

**Refresh.** Make a new preview with fresh filenames. Use `refresh-prepare` with `preview_report` and `project_id`. Check the new plan, then run `refresh` with that plan and a new operation ID. Check `status` afterwards. To inspect a particular version, include its positive `version` number.

The launcher accepts structured JSON only. It checks the distro, user, binary, scripts, socket, writer UID and logical store ID. It provides no general shell endpoint. More facility requirements, all command fields, rollback behavior and proof limits are in [the matching source archive](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-source.zip) at `integrations/soak09/developer-notes.md`.

Native hooks use the explicit `hook-soak` operation and pipe the original JSON on stdin. The command file holds endpoint metadata only. The launcher keeps payloads out of process arguments and temporary files. For example, set `operation` to `hook-soak` and `parameters` to `{ "project_id": "prj-22222222222222222222222222222222", "host": "codex", "profile": "native", "event": "UserPromptSubmit" }`, then pipe a native payload to `launch-client.ps1 -CommandFile hook-command.json`. `no_retain: true` returns without reading stdin. Runtime hook registration is a separate explicit setup step.

| Project operation | Required parameters |
| --- | --- |
| `invoke` | `request` (absolute WSL path or `-`) and `operation_id` |
| `context` | `request`, `host`, `profile` and `session_id` |
| `jobs` | `project_id` |

A `-` request reads from stdin, with no output file.

Before binding a project, set the command file's `operation` to `doctor` and `parameters` to `{}`, then run `pwsh -NoProfile -File $launcher -CommandFile command.json` from the kit directory. This checks installed file pins and calls only the pinned broker's read-only status endpoint. It opens no database directly.

Use `capsule` with `project_id`, `host`, `profile`, and `session_id` for a fresh startup capsule. `compaction: true` requests its post-compaction placement. The native SessionStart route asks for the same fresh bounded result automatically. A refused or unavailable capsule produces no native context.

## Stage host setup and Skills

If you already staged the client in the setup guide, skip this section. Otherwise, after adding the project, select a **new output directory** for the host. The generated settings refer to it by absolute path. Keep it in place. For a trial without new session capture, add `--no-retain` to the staging command before running it.

```powershell
$stage = Join-Path $env:LOCALAPPDATA ('CortexSoak09-' + [guid]::NewGuid().ToString('N'))
python integrations/soak09/stage-client.py --instance trial --distro Ubuntu-24.04 --client-user $client --project-id $project --host codex --profile native --session-id selected-session --host-workspace-root $workspace --output-dir $stage
Get-Content (Join-Path $stage 'NEXT-STEPS.md')
Get-Content (Join-Path $stage 'binding-command.json')
```

Check the workspace, project and executable paths. When the binding is correct, apply it once and inspect the MCP launch plan.

```powershell
pwsh -NoProfile -File (Join-Path $stage 'launch-client.ps1') -CommandFile (Join-Path $stage 'binding-command.json')
pwsh -NoProfile -File (Join-Path $stage 'launch-mcp.ps1') -CommandFile (Join-Path $stage 'mcp-command.json') -PlanOnly
```

For Claude Code use `--host claude-code` with a new staging directory. Staging leaves host configuration untouched. Review the generated host declaration, bindings, optional Skills and hooks before enabling them. Verify the connected store ID in a fresh chat. Follow the [daily handoff exercise](../../docs/guides/CORTEX_0_9_DAILY_USE.md) with synthetic data before using project files.

The MCP launcher uses a live stdio stream. A connected client may send retrieved material to its provider. Authorized reads remain available with `--no-retain`. MCP session controls cover only the fixed session. Native hooks use actual chat session IDs. Set `CORTEX_HOOKS_DISABLE=1` in the environment that launches the client and restart it to stop native hooks.

## Review memories and Rules

The eight scoped MCP tools include active-memory Search/Show/Why and restrictive source-index revocation. Capture creates candidates; retrieval does not accept them. Source-index revocation retains original project custody and does not promise physical erasure.

Memory lifecycle and Rules administration run offline as the dedicated writer, with the selected service stopped. Inspect command help on the installed Linux executable:

```bash
/usr/local/libexec/cortex-soak09/instances/trial/cortex broker soak-memory-admin --help
/usr/local/libexec/cortex-soak09/instances/trial/cortex broker soak-memory-queue --help
/usr/local/libexec/cortex-soak09/instances/trial/cortex broker soak-rules-propose --help
/usr/local/libexec/cortex-soak09/instances/trial/cortex broker soak-rules-activate --help
/usr/local/libexec/cortex-soak09/instances/trial/cortex broker soak-rules-deactivate --help
```

The candidate queue lists authorized metadata without claims or admission. Memory review defaults to a complete preview. Keep its exact expected row hash and operation ID when applying. Edit records a new sourced correction and supersedes the old memory. Rules proposal defaults to a complete candidate preview, then stores that exact confirmed proposal. Activation is a separate console review with an exact expected previous bundle. Deactivation also previews before its exact confirmed console review. A noninteractive caller cannot approve these actions. Restart the service after completing the offline operation.

After an unknown result, preserve the original operation ID and exact arguments. Use the corresponding recovery command for a reported canonical split; do not repair SQLite/JSONL or generate a replacement request to hide an uncertain outcome.
