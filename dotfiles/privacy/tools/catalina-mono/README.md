# Catalina Mono

Checked 2026-12-19 against the [public fork](https://github.com/DF-wu/catalina-mono/blob/9bb08331b0fa8534980f3b32a0b48a34831ecb00/README.md), commit `9bb08331b0fa`. The older repository name redirects here.

Merge [core-config.yaml](core-config.yaml) into the [Core data directory's `core-config.yaml`](https://github.com/DF-wu/catalina-mono/blob/9bb08331b0fa8534980f3b32a0b48a34831ecb00/packages/utils/core-config.ts#L166-L170). Keep the existing config version and all other keys. Both [boolean defaults](https://github.com/DF-wu/catalina-mono/blob/9bb08331b0fa8534980f3b32a0b48a34831ecb00/packages/utils/core-config/v1.ts#L864-L882) are false. `telemetry.errors` controls sanitized error diagnostics and breadcrumbs. `telemetry.usage` controls per-run model, latency and token metrics.

Set `LILAC_TELEMETRY_DISABLED=1` in the **Core process environment** before startup. The [environment parser](https://github.com/DF-wu/catalina-mono/blob/9bb08331b0fa8534980f3b32a0b48a34831ecb00/packages/utils/env.ts#L65-L69) and [runtime](https://github.com/DF-wu/catalina-mono/blob/9bb08331b0fa8534980f3b32a0b48a34831ecb00/apps/core/src/runtime/create-core-runtime.ts#L673-L689) pass this override to the [client](https://github.com/DF-wu/catalina-mono/blob/9bb08331b0fa8534980f3b32a0b48a34831ecb00/packages/utils/telemetry.ts#L931-L975), which blocks both categories even if enabled in YAML. Enabled events go through a [proxy to PostHog](https://github.com/DF-wu/catalina-mono/blob/9bb08331b0fa8534980f3b32a0b48a34831ecb00/workers/telemetry-proxy/src/index.ts#L1442-L1457).

**Verify** in local [runtime memory diagnostics](https://github.com/DF-wu/catalina-mono/blob/9bb08331b0fa8534980f3b32a0b48a34831ecb00/apps/core/src/runtime/create-core-runtime.ts#L1619-L1632), if available. Check only `memoryDiagnostics.telemetry.errorsEnabled` and `usageEnabled`, both false. Keep the full health response private.

Local logs, separately configured [OpenObserve forwarding](https://github.com/DF-wu/catalina-mono/blob/9bb08331b0fa8534980f3b32a0b48a34831ecb00/packages/utils/logging.ts#L88-L120), integrations, model traffic and provider training choices are independent.
