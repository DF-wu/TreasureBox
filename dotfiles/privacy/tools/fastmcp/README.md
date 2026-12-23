# FastMCP

Use `FASTMCP_TELEMETRY_MODE=off` in each Python FastMCP process. [FastMCP 4.2.10](https://github.com/PrefectHQ/fastmcp/blob/623210f25bc2c2620a952dac82d627139e368334/docs/servers/telemetry.mdx#L20-L36) normally instruments requests, with no span export until an SDK and exporter are configured. `off` also skips FastMCP trace context propagation. `propagation_only` still passes context to peers.

Check that [fastmcp.settings.telemetry_mode](https://github.com/PrefectHQ/fastmcp/blob/623210f25bc2c2620a952dac82d627139e368334/fastmcp_slim/fastmcp/telemetry.py#L86-L105) equals `"off"` after app setup. This leaves other instrumentation, tool calls and the [official MCP SDKs](../mcp/) independent.
