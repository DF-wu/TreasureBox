# Chrome DevTools MCP

Checked 2026-12-19 against Google’s [1.17.0 server](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/926947a31681253ff8630990582988e2a820ab73/README.md#usage-statistics).
Two [options default to true](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/926947a31681253ff8630990582988e2a820ab73/src/config/mcp-options.ts#L174-L186).
Merge [config.json](config.json) into the **server’s** active JSON file.

| Set to false | Effect | Equivalent server flag |
| --- | --- | --- |
| `usageStatistics` | Stops [usage logging](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/926947a31681253ff8630990582988e2a820ab73/src/index.ts#L103-L112) such as invocation success, latency and environment details | `--no-usage-statistics` |
| `performanceCrux` | Skips [CrUX lookups](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/926947a31681253ff8630990582988e2a820ab73/src/tools/performance.ts#L353-L402) that can send performance trace URLs to Google | `--no-performance-crux` |

[Config discovery](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/926947a31681253ff8630990582988e2a820ab73/docs/configuration.md#configuration-file) uses the first
file found. Check `--config`, then plugin `$PLUGIN_DATA/cd4a.config.json`, then
`$XDG_CONFIG_HOME/cd4a/config.json` (normally `~/.config/cd4a/config.json`) or
`%LOCALAPPDATA%/Google/cd4a/config.json` on Windows. CLI flags take priority.

For a client-managed launch, append both flags to the server arguments. For
example, in an [MCP client](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/926947a31681253ff8630990582988e2a820ab73/docs/client-configurations.md) using `npx`,
keep existing connection options and add the flags as shown below.

```sh
npx -y chrome-devtools-mcp@1.17.0 --no-usage-statistics --no-performance-crux
```

Alternatively, `CHROME_DEVTOOLS_MCP_NO_USAGE_STATISTICS=1` in the
[server environment](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/926947a31681253ff8630990582988e2a820ab73/src/config/ServerConfig.ts#L214-L221) forces usage
statistics off. **CrUX still needs its own setting or flag.** Restart the server,
check the two values in the selected file and check for conflicting arguments.
For the environment method, look for the local “turning off usage statistics”
notice without sharing logs.

These options do not change Chrome’s own metrics, browsing traffic, trace capture
or data returned to the MCP client. A bundled launcher such as
[Antigravity](../antigravity/) may use another server version or environment.
