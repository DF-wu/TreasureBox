# Model Context Protocol SDKs

No protocol-wide opt-out was identified in the SDK guides. [FastMCP](../fastmcp/) settings apply only to that implementation.

- [Python SDK 2.4.0](https://github.com/modelcontextprotocol/python-sdk/blob/4e6c17e5f16069c97778cdffe673e6fe2fafcaf7/docs/run/opentelemetry.md#L41-L97) instruments servers by default. Leave exporters unconfigured and check any embedding app for automatic instrumentation. Trace context can still cross the connection. Avoid removing middleware by position because that can remove a different handler.
- [TypeScript SDK 2.6.0](https://github.com/modelcontextprotocol/typescript-sdk/blob/fae78de4b96fac9a5999e8dbbaf089750e60461f/docs/advanced/opentelemetry.md#L5-L9) defaults to off. Check client and server constructor options for `openTelemetry: true` and omit that opt-in. When enabled, [baggage can reach peers](https://github.com/modelcontextprotocol/typescript-sdk/blob/fae78de4b96fac9a5999e8dbbaf089750e60461f/docs/advanced/opentelemetry.md#L85-L90).

Review each server's own reporting and the destinations of tool arguments separately. No test tool call is necessary.
