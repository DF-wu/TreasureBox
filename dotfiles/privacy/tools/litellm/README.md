# LiteLLM Proxy

Set [`LITELLM_TELEMETRY_DISABLED=true`](compose.yaml) on the proxy. In [1.114.2](https://github.com/BerriAI/litellm/blob/262abf4f94f480c68fa062ce63c3765d0ed68903/litellm/proxy/telemetry/settings.py#L34-L49) this Boolean [overrides saved telemetry groups](https://github.com/BerriAI/litellm/blob/262abf4f94f480c68fa062ce63c3765d0ed68903/litellm/proxy/telemetry/settings.py#L71-L99). No groups are selected by default. Reports can target a local table or a configured HTTP endpoint. The [startup check](https://github.com/BerriAI/litellm/blob/262abf4f94f480c68fa062ce63c3765d0ed68903/litellm/proxy/telemetry/runtime.py#L131-L155) stops both paths.

Check the proxy environment using the [service check](../services/). This covers proxy reports only. SDK calls, spend logs, callbacks and third-party tracing integrations remain separate.
