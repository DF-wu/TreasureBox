# OpenCode

Checked 2026-12-19 against [Anomaly's OpenCode 2.6.4](https://github.com/anomalyco/opencode/blob/v2.6.4/README.md#L49-L55) (formerly SST) and the older [`opencode-ai` 1.19.6](https://registry.npmjs.org/opencode-ai/1.19.6). Check `opencode --version` before choosing a fragment.

## Current CLI and desktop

For 2.6.4 (`@opencode/cli`), no supported general analytics or crash-upload switch was found in the [configuration schema](https://opencode.ai/config.json). The schema still lists `experimental.openTelemetry` as deprecated, but the [v2 loader marks it unsupported](https://github.com/anomalyco/opencode/blob/v2.6.4/packages/core/src/config/normalize.ts#L47-L53). Skip the v1 fragment.

The [CLI and server](https://github.com/anomalyco/opencode/blob/v2.6.4/packages/util/src/observability.ts#L20-L53) keep local logs and can export logs and traces to a collector when `OTEL_EXPORTER_OTLP_ENDPOINT` is set. The [Rust CLI](https://github.com/anomalyco/opencode/blob/v2.6.4/packages/cli-rs/crates/cli/src/telemetry.rs#L44-L57) also reads it for log export. For a POSIX launch without inherited export, use a subshell, e.g. `(unset OTEL_EXPORTER_OTLP_ENDPOINT && exec opencode)`. Apply the same isolation to any separately started server. Check `test -z "${OTEL_EXPORTER_OTLP_ENDPOINT:-}"` in the launch context without printing the endpoint or headers.

[Native desktop performance traces](https://github.com/anomalyco/opencode/blob/v2.6.4/packages/desktop/crates/opencode-platform/src/telemetry.rs#L1-L7) go to a loopback collector. `OPENCODE_RUNE_OTEL=0` in that app's launch environment [disables that local handoff](https://github.com/anomalyco/opencode/blob/v2.6.4/packages/desktop/crates/opencode-platform/src/telemetry.rs#L119-L129). It is separate from remote export.

## Legacy 1.19.6 only

Merge [v1/opencode.json](v1/opencode.json) into [`~/.config/opencode/opencode.json`](https://github.com/anomalyco/opencode/blob/v1.19.6/packages/web/src/content/docs/config.mdx#L43-L55). Check that `experimental.openTelemetry` remains boolean `false` after project overrides. This disables [AI SDK call spans](https://github.com/anomalyco/opencode/blob/v1.19.6/packages/opencode/src/session/llm.ts#L343-L351). [Other OTLP exports](https://github.com/anomalyco/opencode/blob/v1.19.6/packages/core/src/observability/otlp.ts#L50-L58) and Sentry in builds configured for [web](https://github.com/anomalyco/opencode/blob/v1.19.6/packages/app/src/entry.tsx#L133-L150) or [desktop](https://github.com/anomalyco/opencode/blob/v1.19.6/packages/desktop/src/renderer/index.tsx#L40-L60) are separate. No user-level Sentry opt-out was evident in those initializers.

**Existing public links** may still expose transcripts. [Older sharing docs](https://github.com/anomalyco/opencode/blob/v1.19.6/packages/web/src/content/docs/share.mdx#L14-L20) describe syncing history. [1.19.6 discontinued sharing and only clears the local link on unshare](https://github.com/anomalyco/opencode/blob/v1.19.6/packages/opencode/src/share/session.ts#L19-L28). [2.6.4 marks sharing removed](https://github.com/anomalyco/opencode/blob/v2.6.4/packages/tui/src/config/keybind.ts#L128-L129). Never assume an old remote copy was deleted. Provider requests, account training choices and plugin traffic remain independent.
