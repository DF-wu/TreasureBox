# OpenAI Codex

Checked 2026-12-19 against [CLI 0.179.0 and its schema](https://github.com/openai/codex/blob/rust-v0.179.0/codex-rs/core/config.schema.json) and the [published schema](https://learn.chatgpt.com/docs/config-schema.json).

Merge [config.toml](config.toml) into `$CODEX_HOME/config.toml` (normally `~/.codex/config.toml`). Edit existing tables in place, including any `[otel.tool_result]` table. Replace conflicting exporter definitions, including nested exporter tables. Restart local clients.

## What changes

- **Analytics.** `analytics.enabled = false` opts out of [OpenAI analytics across local Codex surfaces](https://github.com/openai/codex/blob/rust-v0.179.0/codex-rs/core/src/config/mod.rs#L1290-L1297) and built-in Statsig metrics. Defaults vary by client, including the [IDE app server](https://github.com/openai/codex/blob/rust-v0.179.0/codex-rs/cli/src/main.rs#L619-L635). [Feature configuration](https://github.com/openai/codex/blob/rust-v0.179.0/codex-rs/core/src/statsig.rs#L121-L146) can still run with exposure logging off.
- **OpenTelemetry.** [Custom metrics are independent](https://learn.chatgpt.com/docs/config-file/config-advanced#metrics). The fragment sets the [log, trace and metrics exporters](https://github.com/openai/codex/blob/rust-v0.179.0/codex-rs/core/src/config/otel.rs#L14-L36) to the string `"none"`. It also keeps prompts, agent replies and Guardian assessments out of their opt-in [log fields](https://learn.chatgpt.com/docs/config-file/config-advanced#what-gets-emitted) and [limits tool-result previews to zero bytes](https://github.com/openai/codex/blob/rust-v0.179.0/codex-rs/otel/src/tool_result_tests.rs#L47-L60). Local events, errors and metadata can still exist.
- **Feedback.** [Feedback uploads](https://learn.chatgpt.com/docs/config-file/config-advanced#feedback-controls) are disabled across the CLI, IDE extension and ChatGPT desktop app. Explicit local diagnostic exports remain possible. The [configuration reference](https://learn.chatgpt.com/docs/config-file/config-reference) and [desktop settings](https://learn.chatgpt.com/docs/reference/settings) document no general telemetry-off environment variable or separate universal crash-report switch. Editor and OS diagnostics have their own controls.

## What to check

The [CLI and IDE share configuration](https://learn.chatgpt.com/docs/config-file/config-basic#configuration-precedence). Open **Codex Settings → Open config.toml** in the IDE and inspect only the fragment keys. Check selected profiles, trusted project files and CLI overrides, in increasing priority. [Managed requirements](https://learn.chatgpt.com/docs/enterprise/managed-configuration#enforce-opentelemetry-settings) can enforce exporters and logging. Check the machine running Codex. Local files cannot establish cloud task policy.

Model requests still transmit task context to the chosen service. For personal ChatGPT accounts, turn off **Settings → Data controls → Improve the model for everyone** for new tasks. Voluntary response feedback can still share an associated conversation. Business, Enterprise, Edu and API training defaults and data-sharing agreements differ. See [OpenAI's data-use policy](https://help.openai.com/en/articles/5722486-how-your-data-is-used-to-improve-model-performance).
