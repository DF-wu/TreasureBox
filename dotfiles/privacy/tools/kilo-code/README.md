# Kilo Code

Checked 2026-12-19 against the [VS Code extension](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-vscode/package.json)
and [`@kilocode/cli`](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/opencode/package.json), both **7.10.0**.

## Product telemetry

- **Standalone CLI** — Merge [kilo.jsonc](kilo.jsonc) into the global
  `~/.config/kilo/kilo.jsonc` (or `$XDG_CONFIG_HOME/kilo/kilo.jsonc`).
  [`experimental.openTelemetry`](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/core/src/v1/config/config.ts#L352-L354)
  defaults to `true`. Set it to `false` to opt out of usage, performance and
  error events. [Startup reads global config](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/opencode/src/kilocode/cli/setup.ts#L92-L109).
  Project files, `KILO_CONFIG` and inline config alone are insufficient.
  For a single launch use `KILO_TELEMETRY_LEVEL=off kilo`. Restart the actual
  CLI or server, including any server you attach to.
- **VS Code** — In Kilo settings, open **About Kilo Code → Telemetry** and turn
  [**Enable telemetry**](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-vscode/webview-ui/src/i18n/en.ts#L870-L873) off. The [7.10.0 switch](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-vscode/webview-ui/src/components/settings/AboutKiloCodeTab.tsx#L268-L289)
  [writes the shared global preference](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/opencode/src/kilocode/server/httpapi/handlers/telemetry.ts#L27-L46).
  To also turn off VS Code telemetry editor-wide, merge
  [vscode-settings.json](vscode-settings.json) into [VS Code user settings](https://code.visualstudio.com/docs/configure/telemetry).
  The [extension checks the editor’s consent](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-vscode/src/services/telemetry/telemetry-proxy.ts#L44-L75)
  and [passes it to the managed backend](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-vscode/src/services/cli-backend/server-manager.ts#L172-L180).

**Version caveat.** The [product guide](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-docs/pages/getting-started/settings/product-telemetry.md#vs-code)
describes editor precedence. In 7.10.0 the [backend check](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-telemetry/src/telemetry.ts#L158-L176)
requires config, inherited environment and editor consent together. An editor
opt-in cannot lift a backend opt-out. Verify the Kilo switch and editor setting
separately after restart. For the launch environment, `test "${KILO_TELEMETRY_LEVEL-}" = off`
checks only that shell. Opting out does not delete past uploads.

## Other outbound data

- The second [config key](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/core/src/v1/config/config.ts#L158-L160),
  `hide_prompt_training_models: true`, applies to **Kilo Gateway**. Either
  this setting or `KILO_DATA_COLLECTION=deny` [filters flagged models](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/opencode/src/provider/provider.ts#L1891-L1900)
  and requests [provider collection denial](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/opencode/src/kilocode/provider/uts-gateway.ts#L498-L511)
  in the [request body](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-gateway/src/responses.ts#L31-L58).
  This can reduce model availability. [Unmarked models and other providers](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-docs/pages/getting-started/settings/index.md#prompt-training-model-visibility)
  can remain. Check provider terms and account controls separately.
- To stop [OTLP logs and traces](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/core/src/observability/otlp.ts),
  launch with `env -u OTEL_EXPORTER_OTLP_ENDPOINT KILO_TELEMETRY_LEVEL=off kilo`.
  [Traces also check consent](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/core/src/kilocode/otlp.ts#L12-L62).
  The product switch alone does not remove the log exporter.
- Inference, authentication, billing and deliberate sharing still send data.
  [Kilo Desktop crash reports](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/kilo-docs/pages/getting-started/settings/product-telemetry.md#kilo-desktop)
  have their own **Settings → General → Privacy** switch.
- To block creation of public session links through the [session sharing service](https://github.com/Kilo-Org/kilocode/blob/e615748f03952a2213477a7607a0aa1fb99e405d/packages/opencode/src/share/session.ts#L24-L45),
  optionally merge `"share": "disabled"` at the top level of Kilo config.
  This also blocks manual sharing through that service.
