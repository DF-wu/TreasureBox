# GitHub Copilot

Checked 2026-12-19 against [Copilot CLI v1.0.129](https://github.com/github/copilot-cli/releases/tag/v1.0.129) and [VS Code 1.151.1 with Copilot Chat 0.79.0](https://github.com/microsoft/vscode/blob/1.151.1/extensions/copilot/package.json).

## Standalone CLI

Launch with `copilot --disable-client-telemetry` **each time**. With the current [GitHub CLI wrapper](https://cli.github.com/manual/gh_copilot), use `gh copilot -- --disable-client-telemetry`. The [deprecated extension's Optional Usage Analytics menu](https://github.com/github/gh-copilot/blob/98ba986c2ca3a606f47e081a97316523bf0ef473/README.md#L155-L170) belongs to the old client.

The [flag](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-command-reference#command-line-options) stops client telemetry uploads. Server telemetry, authentication and model requests continue. The [environment list](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-command-reference#environment-variables) and [user settings](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-config-dir-reference#configuration-file-settings) document no equivalent persistent switch or separate crash opt-out. GitHub [replaced the installation-token opt-out](https://github.com/github/copilot-cli/blob/v1.0.129/changelog.md#L132) `COPILOT_INSTALLATION_TELEMETRY=false` with the flag. [Feedback with logs](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-command-reference#collecting-and-sharing-debug-logs) requires separate consent.

[Runtime OpenTelemetry](https://docs.github.com/en/copilot/reference/enterprise-administrators/opentelemetry-reference#otel-environment-variables) defaults off. Leave `COPILOT_OTEL_ENABLED`, `OTEL_EXPORTER_OTLP_ENDPOINT` and `COPILOT_OTEL_FILE_EXPORTER_PATH` unset for this process. An endpoint or file path independently enables collection. Leave both `OTEL_INSTRUMENTATION_GENAI_CAPTURE_CONTENT` and its legacy `OTEL_INSTRUMENTATION_GENAI_CAPTURE_MESSAGE_CONTENT` fallback unset to avoid opting into [content capture](https://docs.github.com/en/copilot/reference/enterprise-administrators/opentelemetry-reference#content-capture). Check managed telemetry policy too.

## VS Code extension

Merge [vscode.settings.json](vscode.settings.json) into **Preferences → Open User Settings (JSON)**. Restart VS Code and any remote agent host. These keys are specific to VS Code.

- [`telemetry.telemetryLevel`](https://code.visualstudio.com/docs/configure/telemetry) uses the string `"off"` editor-wide for usage, errors and crashes. [Copilot session telemetry](https://github.com/microsoft/vscode/blob/1.151.1/src/vs/platform/agentHost/node/copilot/copilotSessionLauncher.ts#L1196-L1217) checks this level. Other extensions can have independent policies.
- [Agent Host export](https://github.com/microsoft/vscode/blob/1.151.1/src/vs/platform/agentHost/OTEL.md#L333-L355) and [extension-hosted export](https://github.com/microsoft/vscode/blob/1.151.1/extensions/copilot/package.json#L4790-L4875) have separate boolean settings. The fragment disables both and their content capture, plus extension identity capture. [Managed policy, inherited variables and optional local database exporters](https://code.visualstudio.com/docs/agents/guides/monitoring-agents) can enable tracing independently. Local debug views can still contain prompts.

**Verify** the flag in `copilot --help` and inspect the launch command locally. In Settings, search each key and check for policy overrides. Avoid sharing traces, logs or environment dumps.

For eligible personal accounts set **Copilot settings → Allow GitHub to use my data for AI model training → Disabled**. [GitHub's training policy](https://docs.github.com/en/copilot/how-tos/manage-your-account/managing-copilot-policies-as-an-individual-subscriber#model-training-and-improvements) describes education exceptions and separate Business and Enterprise protections.
