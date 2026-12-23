# Chroma

The [Python 1.5.9 settings](https://github.com/chroma-core/chroma/blob/11f3c7435e71024aa0a2b53710a28d3289d922d1/chromadb/config.py#L223-L230) still expose `anonymized_telemetry`, but the [bundled PostHog capture method](https://github.com/chroma-core/chroma/blob/11f3c7435e71024aa0a2b53710a28d3289d922d1/chromadb/telemetry/product/posthog.py) simply returns without sending anything. The [older telemetry description](https://github.com/chroma-core/chroma/blob/11f3c7435e71024aa0a2b53710a28d3289d922d1/chromadb/telemetry/README.md) alone is insufficient evidence for adding `ANONYMIZED_TELEMETRY` to shared defaults.

Check the installed version with `python -c 'from importlib.metadata import version; print(version("chromadb"))'`. For another version or a custom client, inspect its capture implementation. This finding covers only that Python handler. Operator tracing, embedding APIs and remote database queries are independent.
