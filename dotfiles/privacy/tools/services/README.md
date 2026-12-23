# Self-hosted services

Checked 2026-12-19. Choose only the controls for the services you run.

- **Server reporting** — [Arcane](../arcane/) · [Grafana](../grafana/) · [Meilisearch](../meilisearch/) · [n8n](../n8n/) · [Netdata Agent](../netdata/) · [Qdrant](../qdrant/)
- **AI services** — [Langfuse](../langfuse/) · [LibreChat](../librechat/) · [LiteLLM Proxy](../litellm/) · [Ollama](../ollama/) · [Open WebUI](../open-webui/) · [vLLM](../vllm/) and [AI libraries](../ai-libraries/)
- **UI consent** — [Home Assistant](../home-assistant/) · [Nextcloud](../nextcloud/)
- **Local metrics or obsolete switches** — [Frigate](../frigate/) · [Immich](../immich/) · [Portainer](../portainer/) · [Chroma](../chroma/)

## Apply to the right process

A shell export affects child processes. A daemon needs its own service environment. A [Compose interpolation file](https://docs.docker.com/compose/how-tos/environment-variables/variable-interpolation/) alone does not inject values into a container. Merge only the needed entries under that service's [environment](https://docs.docker.com/compose/how-tos/environment-variables/set-environment-variables/) or use a dedicated service `env_file`. Preserve unrelated keys. Never give the entire [workstation profile](../../privacy.env) to a container. Files named `compose.yaml` here start at the service level. The [New API](../new-api/) and [DeepSeek Harness](../deepseek-harness/) overrides include `services:` and require matching service names. Keep environment values as quoted strings.

Apply before first start. For an existing deployment, restart the affected process or [recreate the container](https://docs.docker.com/reference/cli/docker/compose/restart/) after changing its environment. Do not give generic variables to unrelated services.

## Verify privately

Where a shell is available, run a single comparison in the target runtime. This example checks n8n inside its container.

```sh
test "${N8N_DIAGNOSTICS_ENABLED:-}" = false
```

Exit status zero confirms the literal is present in that shell. Check the application's effective setting too, especially if persisted options or code can override it. Avoid dumping environment variables, logs, rendered configuration or telemetry responses. Usage reporting, crash diagnostics, voluntary feedback and application requests can have separate destinations.
