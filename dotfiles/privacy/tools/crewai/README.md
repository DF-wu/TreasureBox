# CrewAI

- `CREWAI_DISABLE_TELEMETRY=true` stops the [1.15.54 usage exporter](https://github.com/crewAIInc/crewAI/blob/a991e3cbfbcd22595192217a051bca421835755b/lib/crewai-core/src/crewai_core/telemetry.py#L292-L316) through its [environment gate](https://github.com/crewAIInc/crewAI/blob/a991e3cbfbcd22595192217a051bca421835755b/lib/crewai-core/src/crewai_core/telemetry.py#L330-L362). Leave [share_crew](https://github.com/crewAIInc/crewAI/blob/a991e3cbfbcd22595192217a051bca421835755b/docs/edge/en/telemetry.mdx#L23-L38) off to avoid detailed task sharing.
- `CREWAI_TRACING_ENABLED=false` separately disables AMP tracing by default, including traces used by evaluations. [Explicit overrides win](https://github.com/crewAIInc/crewAI/blob/a991e3cbfbcd22595192217a051bca421835755b/lib/crewai/src/crewai/events/listeners/tracing/utils.py#L145-L181).

Before running a crew, check both literals in its environment and look for `tracing=True` on crews or flows. Inference and tool traffic continue.
