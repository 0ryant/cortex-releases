# Cortex 0.9 experimental soak

Install into a **new** WSL2 Ubuntu profile, then use the pinned Windows launcher for project preview, add, refresh and status. Existing Cortex data is not adopted or migrated. Start with the [customer setup guide](../../docs/guides/CORTEX_0_9_USER_GUIDE.md).

For scanned PDFs, install Ubuntu's `poppler-utils` and `tesseract-ocr` packages first. The worker uses `/usr/bin/pdftoppm` and `/usr/bin/tesseract`; missing engines leave an explicit retryable extraction result.

## Install and start

Inside the selected WSL distro, using the reviewed Linux executable and its exact SHA256:

```bash
python3 integrations/soak09/install.py --instance trial --distro Ubuntu-24.04 --client-user pilotuser --writer-binary /absolute/reviewed/cortex --writer-sha256 '<SHA256>'
sudo --preserve-env=WSL_DISTRO_NAME,WSL_INTEROP python3 integrations/soak09/install.py --instance trial --distro Ubuntu-24.04 --client-user pilotuser --writer-binary /absolute/reviewed/cortex --writer-sha256 '<SHA256>' --apply
sudo systemctl start cortex-soak09-trial.service
```

The first command is a plan. Apply creates a fresh non-login writer, socket group and protected store; it leaves the service stopped and disabled. Keep the reported logical store ID and manifest. An executable without `broker soak-init` refuses before installation.

To restart this selected instance automatically when WSL wakes, use `sudo systemctl enable --now cortex-soak09-trial.service` in place of the final start command.

## Windows project loop

Use PowerShell7.4+. Replace the example user/home/source paths. Create a separate reports directory **outside the source being scanned**:

```powershell
$wsl = Join-Path $env:WINDIR 'System32/wsl.exe'
& $wsl --distribution Ubuntu-24.04 --user pilotuser --exec /usr/bin/mkdir --mode=700 /home/pilotuser/cortex-soak-reports
$launcher = 'integrations/soak09/launch-client.ps1'
$base = @{schema='cortex.soak09.command.v1'; instance='trial'; distro='Ubuntu-24.04'; client_user='pilotuser'}
function Save-SoakCommand($value, $file) { $value | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $file -Encoding utf8 }

$new = $base.Clone(); $new.operation='new-id'; $new.parameters=@{}
Save-SoakCommand $new new-id.json
$project = (pwsh -NoProfile -File $launcher -CommandFile new-id.json | ConvertFrom-Json).project_id

$preview=$base.Clone(); $preview.operation='preview'
$preview.parameters=@{source='/home/pilotuser/project'; project_id=$project; kind='directory'}
$preview.output_file='/home/pilotuser/cortex-soak-reports/preview.json'
Save-SoakCommand $preview preview-command.json
pwsh -NoProfile -File $launcher -CommandFile preview-command.json -PlanOnly
pwsh -NoProfile -File $launcher -CommandFile preview-command.json

$prepare=$base.Clone(); $prepare.operation='prepare'
$prepare.parameters=@{preview_report=$preview.output_file}
$prepare.output_file='/home/pilotuser/cortex-soak-reports/plan.json'
Save-SoakCommand $prepare prepare-command.json
pwsh -NoProfile -File $launcher -CommandFile prepare-command.json

$add=$base.Clone(); $add.operation='add'
$add.parameters=@{plan=$prepare.output_file; operation_id=('op-'+[guid]::NewGuid().ToString('N'))}
Save-SoakCommand $add add-command.json
pwsh -NoProfile -File $launcher -CommandFile add-command.json

$status=$base.Clone(); $status.operation='status'; $status.parameters=@{project_id=$project}
Save-SoakCommand $status status-command.json
pwsh -NoProfile -File $launcher -CommandFile status-command.json
```

`output_file` saves successful JSON directly inside WSL as the ordinary client. It requires an existing client-owned mode0700 parent and a new filename, caps output at8MiB, publishes atomically without overwrite, and uses mode0600. Existing files, symlinks, invalid JSON and failed commands preserve existing content. `no_retain:true` never saves an output file. Reusing a report filename refuses: choose a fresh filename for each preview/plan.

Keep `add-command.json` and its exact plan for retries. After a timeout, run the **same command file**: the CLI queries the recorded outcome before recapturing source. Do not generate a new operation ID to hide an unknown result. If a command saved a receipt using `output_file`, omit that output field when retrying after the file already exists.

Refresh uses a new preview/report filename, `operation:'refresh-prepare'` with `preview_report` and `project_id`, then `operation:'refresh'` with its newly saved plan and a new operation ID. `status` optionally accepts a positive `version`.

The launcher accepts typed JSON only. Distro, user, installed binary, scripts, socket, writer UID and logical store ID are pinned; no shell or arbitrary program endpoint is exposed. More facility requirements, all command fields, rollback behavior and proof limits are in [the matching source archive](https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-r1/cortex-0.9.0-r1-source.zip) at `integrations/soak09/developer-notes.md`.

Native hooks use the explicit `hook-soak` operation and pipe the original JSON on stdin. The command file holds endpoint metadata only; payloads never go in argv or temporary files. For example, set `operation` to `hook-soak` and `parameters` to `{ "project_id": "prj-22222222222222222222222222222222", "host": "codex", "profile": "native", "event": "UserPromptSubmit" }`, then pipe a native payload to `launch-client.ps1 -CommandFile hook-command.json`. `no_retain: true` returns without reading stdin. Runtime hook registration is a separate explicit setup step.

`invoke`, `context` and `jobs` are fixed project operations. `invoke` takes `request` (an absolute WSL path or `-`) and `operation_id`; `context` takes `request`, `host`, `profile`, and `session_id`; `jobs` takes `project_id`. A `-` request is sent on stdin, with no output file.

Before binding a project, set the command file's `operation` to `doctor` and `parameters` to `{}`, then run `./launch-client.ps1 -CommandFile command.json`. This checks installed file pins and calls only the pinned broker's read-only status endpoint. It opens no database directly.

Use `capsule` with `project_id`, `host`, `profile`, and `session_id` for a fresh startup capsule; `compaction: true` requests its post-compaction placement. The native SessionStart route asks for the same fresh bounded result automatically. A refused or unavailable capsule produces no native context.

## Stage host setup and Skills

After adding the project, generate a **new output directory** for the selected host:

```powershell
python integrations/soak09/stage-client.py --instance trial --distro Ubuntu-24.04 --client-user pilotuser --project-id $project --host codex --profile native --session-id selected-session --host-workspace-root 'C:\work\project' --output-dir C:\cortex-staged-codex
pwsh -NoProfile -File C:\cortex-staged-codex\launch-client.ps1 -CommandFile C:\cortex-staged-codex\binding-command.json
pwsh -NoProfile -File C:\cortex-staged-codex\launch-mcp.ps1 -CommandFile C:\cortex-staged-codex\mcp-command.json -PlanOnly
```

Use `--host claude-code` with another new output directory for Claude. Review and merge only the generated host declaration after a separate authorized setup action. Staging never writes runtime roots or proves hook trust/reload/emission. The staged Skills use only the fresh server's names and never fall back to a legacy store. Runtime management routes are listed as unavailable until their actual schema is joined.

`launch-mcp.ps1` is a live stdio stream, distinct from the one-shot hook input route. It validates fixed metadata and installation pins through the Linux helper and keeps payloads off argv/disk. `--no-retain` in staged metadata suppresses MCP capture while retaining authorized reads. MCP session controls affect the fixed selected session; native hooks use actual payload session IDs. Use `CORTEX_HOOKS_DISABLE=1` for the native global stop.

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

The candidate queue lists authorized metadata without claims or admission. Memory review defaults to a complete preview. Keep its exact expected row hash and operation ID when applying. Edit records a new sourced correction and supersedes the old memory. Rules proposal defaults to a complete candidate preview, then stores that exact confirmed proposal; activation is a separate console review with an exact expected previous bundle. Deactivation also previews before its exact confirmed console review. A noninteractive caller cannot approve these actions. Restart the service after completing the offline operation.

After an unknown result, preserve the original operation ID and exact arguments. Use the corresponding recovery command for a reported canonical split; do not repair SQLite/JSONL or generate a replacement request to hide an uncertain outcome.
