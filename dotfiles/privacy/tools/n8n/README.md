# n8n

Set [`N8N_DIAGNOSTICS_ENABLED=false`](compose.yaml) on self-hosted n8n processes. [The opt-out guide](https://docs.n8n.io/deploy/host-n8n/configure-n8n/security/control-telemetry) covers event telemetry and periodic reports. [Version 3.6.8](https://github.com/n8n-io/n8n/blob/97fb172491482f8cf3767695493857be36541501/packages/@n8n/config/src/configs/diagnostics.config.ts#L14-L25) defaults to true. This also gates [editor telemetry, PostHog and personalization](https://github.com/n8n-io/n8n/blob/97fb172491482f8cf3767695493857be36541501/packages/cli/src/services/frontend.service.ts#L255-L277).

Check the [service environment](../services/) after recreation and reload the editor. Workflow destinations, manually enabled execution tracing and hosted service policies are separate.
