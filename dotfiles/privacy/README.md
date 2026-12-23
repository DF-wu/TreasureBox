# Portable privacy kit

Review [privacy.env](privacy.env), then import it **once from the repository root**
in a fresh terminal before launching tools. This sets process preferences for client
analytics, diagnostics and tracing. Nothing is installed or saved to your profile.

**Before importing**, check the trade-offs. [Claude Code](tools/claude-code/) loses
feature-flag fetching, which can affect Remote Control. [Kilo Gateway](tools/kilo-code/)
can offer fewer models. [Tailscale](tools/tailscale/) may be unable to provide support.
[SDK tracing](tools/ai-libraries/) and some evaluation reporting will stop where these
settings apply. In a private copy, comment out unwanted assignments before importing.

## Import

**sh, Bash or zsh** — Use only a trusted copy. The dot command runs the file as shell code.
This exports the assignments and preserves the previous `allexport` setting.

```sh
case $- in
  *a*) . ./dotfiles/privacy/privacy.env ;;
  *) set -a; . ./dotfiles/privacy/privacy.env; set +a ;;
esac
```

**PowerShell** — Run the [literal importer](Import-Privacy.ps1) in the current session.
It reads the adjacent file, checks all lines and rejects malformed or duplicate entries
before changing the process environment.

```powershell
./dotfiles/privacy/Import-Privacy.ps1
```

Both methods replace matching variables for this shell and future children.
An already running program keeps its old environment. To cover PowerShell's own
startup telemetry, start a new `pwsh` child after importing. For a private copy,
keep the script and env file together and adjust the path.

## Tool index

### Finish setup for the tools you use

`DO_NOT_TRACK=1` covers participating tools only. It leaves separate error reporting,
configured collectors and account training choices to their own controls.
Merge the linked fields into existing settings. Preserve unrelated values and secrets.

| Tool | Action after import |
| --- | --- |
| [Codex](tools/codex/) | Merge [config.toml](tools/codex/config.toml) for analytics, feedback and exporters. Review [ChatGPT training](tools/chatgpt/). |
| [Pi](tools/pi/) | Choose **Don't share** and merge [settings.json](tools/pi/settings.json). Older install-reporting controls were removed in 1.7.0. |
| [OpenCode](tools/opencode/) | Check the version. For v2, unset `OTEL_EXPORTER_OTLP_ENDPOINT` just for the CLI and server. Skip the v1 fragment. |
| [T3 Code](tools/t3-code/) | Merge [service.env](tools/t3-code/service.env) for each background server. Check [feedback and receivers](tools/t3-code/settings.json) and relaunch the desktop app separately. |
| [Claude Code](tools/claude-code/) | Merge [native settings](tools/claude-code/settings.json) for `DISABLE_ERROR_REPORTING=1` and feedback controls. Keep these generic names scoped to Claude. |
| [Antigravity](tools/antigravity/) | Turn off **Enable Telemetry** per account and client. Check the ACP launch flag. The shared keys cover CLI collector export only. |
| [VS Code](tools/vscode/) | Merge [user settings](tools/vscode/settings.json), check [runtime arguments](tools/vscode/argv.json) and restart. Review [Copilot](tools/github-copilot/) separately. |
| [Gemini CLI](tools/gemini-cli/) | Merge [settings.json](tools/gemini-cli/settings.json) for Google usage statistics. |
| [DeepSeek Harness](tools/deepseek-harness/) | Disable session log sharing with the [separate patch](tools/deepseek-harness/cordis.patch.fragment.yml) before first use. |

### Apply and verify

**Launch context matters.** Fully quit GUI apps and launch from the importing shell
where supported. Desktop launchers, remote hosts, existing workers and services can
use different environments. Inject **only the needed keys** into each service or
container. Never pass the entire workstation file to a container. Restart the service
or recreate the container after changes. See [service examples](tools/services/).

**Verify privately.** Run `sh -c 'test "$DO_NOT_TRACK" = 1 && echo inherited'` or
`$env:DO_NOT_TRACK -ceq '1'` in PowerShell. Then check the effective setting on each
tool page. Flags, project files, application code or managed policies can override
environment defaults. Avoid environment dumps, logs and test submissions.
Local records, service requests, manual feedback and provider retention can remain.

**Undo.** Close this shell and relaunch from a clean parent. Removing a line and
reimporting leaves its old value in place. Restore previous native and account
settings separately.

### More tools

These pages also cover tools with no verified opt-out.

- **Agents and integrations** — [agent-browser](tools/agent-browser/) · [Catalina Mono](tools/catalina-mono/) · [Chrome DevTools MCP](tools/chrome-devtools-mcp/) · [Kilo Code](tools/kilo-code/) · [Oh My OpenCode / OpenAgent](tools/oh-my-opencode/) · [MetaMCP](tools/metamcp/)
- **Desktop and network** — [ChatGPT](tools/chatgpt/) · [Chrome](tools/chrome/) · [Claude Desktop](tools/claude-desktop/) · [JetBrains](tools/jetbrains/) · [Tailscale](tools/tailscale/) · [WakaTime](tools/wakatime/) · [Zed](tools/zed/)
- **Build and deploy** — [Developer tools](tools/developer-tools/) · [Cloud tools](tools/cloud-tools/)
- **Gateways** — [CC Switch](tools/cc-switch/) · [CC Switch Web](tools/cc-switch-web/) · [CLIProxyAPI](tools/cli-proxy-api/) · [New API](tools/new-api/) · [Sub2API](tools/sub2api/)
- **[AI libraries](tools/ai-libraries/)** — [CrewAI](tools/crewai/) · [FastMCP](tools/fastmcp/) · [Gradio](tools/gradio/) · [Hugging Face](tools/hugging-face/) · [Langfuse](tools/langfuse/) · [LangSmith](tools/langsmith/) · [MCP SDKs](tools/mcp/) · [OpenAI Agents](tools/openai-agents/) · [PostHog](tools/posthog/) · [Vercel AI SDK](tools/vercel-ai-sdk/)
- **Inference and chat** — [LibreChat](tools/librechat/) · [LiteLLM](tools/litellm/) · [Ollama](tools/ollama/) · [Open WebUI](tools/open-webui/) · [vLLM](tools/vllm/)
- **Search and storage** — [Chroma](tools/chroma/) · [Meilisearch](tools/meilisearch/) · [Qdrant](tools/qdrant/)
- **[Self-hosted services](tools/services/)** — [Arcane](tools/arcane/) · [Frigate](tools/frigate/) · [Grafana](tools/grafana/) · [Home Assistant](tools/home-assistant/) · [Immich](tools/immich/) · [n8n](tools/n8n/) · [Netdata](tools/netdata/) · [Nextcloud](tools/nextcloud/) · [Portainer](tools/portainer/)

## Extend

Use LF, one unique `KEY=value` per line, ASCII identifiers and nonempty values made
of letters, digits, dots, underscores or hyphens. Place a full-line `#` comment
naming the tool, scope and `[tools/<slug>/]` immediately above each assignment.
No secrets, quotes, expansion, inline comments or global tracing switches.
Add dated primary evidence, trade-offs, a private check and any mergeable native
fragment to the tool page, then link it here.
