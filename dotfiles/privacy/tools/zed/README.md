# Zed

Checked 2026-12-19 against Zed 1.33.0. Open **zed: open settings file** and
merge [settings.json](settings.json) into [user settings](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/docs/src/configuring-zed.md#user-settings).
Preserve other keys in both objects. The [defaults](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/assets/settings/default.json#L1749-L1757)
enable metrics and diagnostics.

| Setting | What it controls |
| --- | --- |
| `telemetry.metrics: false` | Stops [client usage events](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/client/src/telemetry.rs#L574-L596) entering the reporting queue. |
| `telemetry.diagnostics: false` | Turns off [crash uploads](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/zed/src/reliability.rs#L51-L75), including previous minidumps on launch. |
| `edit_predictions.allow_data_collection: "no"` | Explicitly declines Zed Edit Prediction training data collection. Use the [string enum](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/settings_content/src/language.rs#L359-L384). `"default"` can reuse a [saved decision](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/edit_prediction/src/edit_prediction.rs#L3237-L3266). |
| `telemetry.anthropic_retention: false` | Keeps [consent](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/language_models/src/provider/cloud.rs#L81-L87) off for [Zed-hosted models requiring retention](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/language_models_cloud/src/language_models_cloud.rs#L717-L730). In this version the [check covers Fable](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/language_models_cloud/src/language_models_cloud.rs#L581-L585). Choose another model if prompted. |

[Hosted service metadata](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/docs/src/telemetry.md#server-side-metrics) for
billing and rate limits remains. Prediction requests can still send editing
context. [Rating an AI response](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/docs/src/ai/ai-improvement.md#L33-L45)
shares the thread, including prompts and replies. Review [provider retention and account terms](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/docs/src/ai/privacy-and-security.md)
separately. [External agents](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/docs/src/ai/external-agents.md) have their
own controls, including [Antigravity ACP](../antigravity/).

**Direct Anthropic API use.** The [Inline Assistant](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/agent_ui/src/inline_assistant.rs#L403-L423)
can send event metadata such as language and platform to Anthropic when using
its provider with an API key. The [reporter](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/language_models/src/provider/anthropic/telemetry.rs#L69-L125)
does not check Zed’s metrics preference. No separate switch was verified.

**Verify** after restarting. In [Settings → Privacy](https://github.com/zed-industries/zed/blob/3b41dc26161f439597e42a189131869c46775d8c/crates/settings_ui/src/page_data.rs#L431-L493),
check both telemetry switches and **Anthropic Data Retention** are off.
Confirm **Training Data Collection** is off under **Privacy** in
the Edit Prediction status menu. Inspect only these keys if checking JSON.
No telemetry log or test prompt is required.
