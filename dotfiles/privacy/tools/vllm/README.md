# vLLM

Set [`VLLM_NO_USAGE_STATS=1`](compose.yaml) before starting the engine or server. [vLLM 0.35.0](https://github.com/vllm-project/vllm/blob/4cc0dd4cb95e7cbe783e2532778520cfda95b914/vllm/envs.py#L858-L865) tests this key against the literal `1`. Alternatively place an empty `do_not_track` file in the engine user's [configuration directory](https://github.com/vllm-project/vllm/blob/4cc0dd4cb95e7cbe783e2532778520cfda95b914/vllm/usage/usage_lib.py#L27-L31), normally [~/.config/vllm](https://github.com/vllm-project/vllm/blob/4cc0dd4cb95e7cbe783e2532778520cfda95b914/docs/usage/usage_stats.md#L54-L61).

In a fresh engine environment, check that [is_usage_stats_enabled()](https://github.com/vllm-project/vllm/blob/4cc0dd4cb95e7cbe783e2532778520cfda95b914/vllm/usage/usage_lib.py#L50-L68) returns `False`. The result is cached. This covers usage reports only. Model fetches, serving metrics and configured tracing remain separate.
