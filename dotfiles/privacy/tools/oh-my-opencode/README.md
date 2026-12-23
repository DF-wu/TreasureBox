# Oh My OpenCode / Oh My OpenAgent

Checked 2026-12-19 against [OmO 5.1.160](https://github.com/code-yeongyu/oh-my-openagent/blob/fbe651a8650399ea703ce755ae588b7d94513516/package.json#L1-L5).

Set `OMO_DISABLE_TELEMETRY=1` before installing or starting OmO. The [environment check](https://github.com/code-yeongyu/oh-my-openagent/blob/fbe651a8650399ea703ce755ae588b7d94513516/packages/telemetry-core/src/env.ts#L3-L40) also gates [OmO's OTLP sender](https://github.com/code-yeongyu/oh-my-openagent/blob/fbe651a8650399ea703ce755ae588b7d94513516/packages/telemetry-core/src/otlp-config.ts#L16-L24). Empty and `0` do not opt out.

Merge [omo.fragment.jsonc](omo.fragment.jsonc) into `~/.omo/omo.jsonc` for persistent coverage, including desktop launches that may miss shell exports. The [unified config](https://github.com/code-yeongyu/oh-my-openagent/blob/fbe651a8650399ea703ce755ae588b7d94513516/docs/reference/configuration.md#L1520-L1541) takes a boolean **inside** the shared `telemetry` object. Only the narrower `[opencode]` block takes `telemetry: false` directly.

[OmO's guide](https://github.com/code-yeongyu/oh-my-openagent/blob/fbe651a8650399ea703ce755ae588b7d94513516/docs/guide/telemetry.md#L32-L58) covers usage and crash reporting. Native and Desktop ask separately. The OpenCode plugin and Codex adapter can send daily activity by default, including at [Codex installation](https://github.com/code-yeongyu/oh-my-openagent/blob/fbe651a8650399ea703ce755ae588b7d94513516/docs/reference/codex-telemetry.md#L18-L27). This leaves host applications' own telemetry, model traffic and provider training controls independent.

Restart and check `omo telemetry status` locally. Look for disabled status without sharing the output.
