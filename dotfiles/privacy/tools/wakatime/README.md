# WakaTime

Checked 2026-12-19 against wakatime-cli 2.28.5. [Heartbeats](https://wakatime.com/help/faq#data-collected)
power time tracking. They can include timestamps, editor, language, project
and machine metadata. This fragment keeps human time tracking enabled.

Merge [wakatime.cfg](wakatime.cfg) into the existing `[settings]` section.
[File precedence](https://github.com/wakatime/wakatime-cli/blob/a1e72ec8bf42f034949be29e826982d8ff775b58/USAGE.md#config-file) is `--config`, then
`$WAKATIME_HOME/.wakatime.cfg`, then an existing `~/.wakatime.cfg`, then
`$XDG_CONFIG_HOME/wakatime/wakatime.cfg` (default `~/.config/wakatime/wakatime.cfg`).
Some plugins create the home file, which takes priority over XDG.

| Choice | Effect and limits |
| --- | --- |
| `hide_file_names`, `hide_branch_names` and `hide_dependencies` set to `true` | [Sanitizes heartbeats](https://github.com/wakatime/wakatime-cli/blob/a1e72ec8bf42f034949be29e826982d8ff775b58/pkg/heartbeat/sanitize.go#L44-L101), retaining file extensions while suppressing paths, branches and imports. File-level reports lose detail. Project names remain visible. |
| `sync_ai_disabled = true` | [Skips AI transcript parsing](https://github.com/wakatime/wakatime-cli/blob/a1e72ec8bf42f034949be29e826982d8ff775b58/pkg/ai/ai.go#L173-L186) for additional activity statistics. Plugins can still report their own activity. |
| `debug = false` and `send_diagnostics_on_errors = false` | Keeps [optional verbose error reporting](https://github.com/wakatime/wakatime-cli/blob/a1e72ec8bf42f034949be29e826982d8ff775b58/cmd/logfile/logfile.go#L27-L44) off. [Panics and certain errors](https://github.com/wakatime/wakatime-cli/blob/a1e72ec8bf42f034949be29e826982d8ff775b58/cmd/run.go#L258-L318) can still trigger uploads, including [database failures](https://github.com/wakatime/wakatime-cli/blob/a1e72ec8bf42f034949be29e826982d8ff775b58/pkg/offline/error.go#L34-L43). No universal crash opt-out was verified. |

Optionally add `hide_project_names = true` for [project pseudonyms](https://wakatime.com/help/faq#sensitive-files).
This can create [`.wakatime-project` files](https://github.com/wakatime/wakatime-cli/blob/a1e72ec8bf42f034949be29e826982d8ff775b58/USAGE.md#config-file) in worktrees.
The CLI’s [`metrics` option](https://github.com/wakatime/wakatime-cli/blob/a1e72ec8bf42f034949be29e826982d8ff775b58/pkg/metrics/metrics.go#L25-L50) writes local
profiling files. Status-bar visibility only changes what you see.

**Verify** the selected file with [single-key reads](https://github.com/wakatime/wakatime-cli/blob/a1e72ec8bf42f034949be29e826982d8ff775b58/cmd/configread/configread.go#L20-L55).
Both should return `true`. Check plugin arguments and imported settings for
overrides. Keep the full INI file and offline queue private.

```sh
wakatime-cli --config-section settings --config-read hide_file_names
wakatime-cli --config-section settings --config-read sync_ai_disabled
```
