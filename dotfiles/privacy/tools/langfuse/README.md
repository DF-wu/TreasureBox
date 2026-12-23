# Langfuse

**Self-hosted OSS** reports usage statistics via [PostHog](https://github.com/langfuse/langfuse/blob/4abee97b1df63b1182a5acc51e68846a9d623b59/web/src/features/telemetry/README.md). Merge [the environment entry](compose.yaml) into the Langfuse web service, or its shared web and worker environment. Keep [`TELEMETRY_ENABLED=false`](https://github.com/langfuse/langfuse/blob/4abee97b1df63b1182a5acc51e68846a9d623b59/web/src/env.mjs#L141-L143) scoped there. [Version 4.101.0](https://github.com/langfuse/langfuse/blob/4abee97b1df63b1182a5acc51e68846a9d623b59/web/src/features/telemetry/index.ts#L33-L59) ignores this setting with an Enterprise license key. Plans with the opt-out entitlement already skip these reports. Cloud has separate controls.

**Python SDK** applications can set `LANGFUSE_TRACING_ENABLED=false` before constructing the [5.3.0 client](https://github.com/langfuse/langfuse-python/blob/076e67faf9a7b3f0a5d86064a96fc3a124db872f/langfuse/_client/client.py#L358-L365). This disables SDK tracing. Server usage reporting and explicit API operations are independent.

Verify the exact string `false` in each relevant process using the [service check](../services/). Confirm the deployment's edition without displaying any license key.
