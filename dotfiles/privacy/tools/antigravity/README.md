# Google Antigravity

Checked 2026-12-19 against Google’s docs and isolated Linux CLI 1.6.1 observations.

## Turn off interaction sharing

In the signed-in CLI, open `/config` or `/settings` and turn **Enable Telemetry** off.
In the App, use **Settings → Account → Enable Telemetry**. In VS Code, run
**Antigravity: Manage Data Sharing & Telemetry**. Reopen the control for each
active account and client. Business CLI accounts show it as off.
[Account settings](https://antigravity.google/docs/settings/#data-collection-settings) ·
[CLI reference](https://antigravity.google/docs/cli/reference/) ·
[VS Code extension](https://antigravity.google/docs/ide/extensions/vscode/)

The [CLI schema](https://antigravity.google/schemas/v1/settings.json) marks
`enableTelemetry` deprecated, ignored on read and removed on save. Use the
account control to opt out of sharing interactions for product and model improvement.
Service requests, feedback processing and safety uses continue. Some third-party
models require sharing and provider safety retention. Check the [Additional Terms §§3 and 5](https://antigravity.google/terms/)
and [plan-specific privacy notice](https://antigravity.google/privacy/).

## Configure the process that actually runs

- **ACP** — To disable telemetry for that server, append `--disable-telemetry`
  after `agy acp`, keeping existing arguments.
  For example, use `agy acp --process-per-session --disable-telemetry`. Check
  `agy acp --help` on the binary selected by the client. The top-level CLI
  rejected this flag in 1.6.1. For a [custom Zed agent](https://antigravity.google/docs/ide/extensions/acp/#flags),
  merge [zed-acp.json](zed-acp.json) into [Zed user settings](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/docs/src/ai/external-agents.md#L171-L186)
  only for a local `agy`. Registry entries may launch another binary.
- **Optional collector** — Start the CLI after importing [privacy.env](../../privacy.env).
  Restart any existing shared server with the same three variables in its own environment.
  `ANTIGRAVITY_OTEL_ENABLED=false` disables collector initialization.
  `ANTIGRAVITY_OTEL_TRACES_EXPORTER=none` and `ANTIGRAVITY_OTEL_LOGS_EXPORTER=none`
  separately suppress the trace and log exporters. The Zed fragment sets all three as
  strings in the agent's `env` object. JSON does not allow inline comments.

Google’s [App 2.39.0 release notes](https://antigravity.google/docs/changelog/)
announce OpenTelemetry export. The variables above were verified specifically on Linux
CLI 1.6.1. In a signed-out, network-isolated `agy --no-server` test with an invalid
`ANTIGRAVITY_OTEL_EXPORTER_OTLP_ENDPOINT`, the CLI logged two endpoint parsing warnings.
With collection enabled, setting either exporter alone to `none` left one warning.
Setting both to `none` left zero, as did setting only the enable switch to `false`.
This test measures initialization only. Signed-in behavior may differ. Separate
Google logging attempts can remain. No general crash-report opt-out was verified.

If browser automation uses [Chrome DevTools MCP](../chrome-devtools-mcp/),
configure that child separately. Check the selected launcher and its two privacy
options without copying command lines, environment dumps or logs.
