# LangChain and LangSmith

Set both `LANGSMITH_TRACING=false` and `LANGSMITH_TRACING_V2=false` before startup. [Python 0.18.0](https://github.com/langchain-ai/langsmith-python/blob/78bd60243868250f9ac1aa1aa35d7ee7c1b3d17e/src/langsmith/utils.py#L119-L145) checks V2 first. [JavaScript 0.16.1](https://github.com/langchain-ai/langsmith-javascript/blob/32fe5111380a2b17b07dd141bbdb60be8ad21dd5/src/lib/env.ts#L1-L12) accepts either key as enabling tracing. Both prefer `LANGSMITH_` to legacy `LANGCHAIN_` for each suffix ([Python](https://github.com/langchain-ai/langsmith-python/blob/78bd60243868250f9ac1aa1aa35d7ee7c1b3d17e/src/langsmith/utils.py#L396-L419), [JavaScript](https://github.com/langchain-ai/langsmith-javascript/blob/32fe5111380a2b17b07dd141bbdb60be8ad21dd5/src/lib/utils/env.ts#L195-L202)). Remove conflicting legacy opt-ins from the app.

Use `LANGSMITH_TEST_TRACKING=false` separately to skip [Python test reporting](https://github.com/langchain-ai/langsmith-python/blob/78bd60243868250f9ac1aa1aa35d7ee7c1b3d17e/src/langsmith/testing/_internal.py#L360-L379). Check in a fresh process before running tests or chains.

```sh
python -c 'from langsmith import utils; print(utils.tracing_is_enabled() is False and utils.test_tracking_is_disabled())'
```

Explicit tracing contexts, active runs, callbacks and direct API writes can override or bypass environment defaults. Model calls still reach their providers.
