# Ollama

The [0.40.24 FAQ](https://github.com/ollama/ollama/blob/f15458bf676886a48e2d8792f8cf6735fae19794/docs/faq.mdx#L184-L206) distinguishes local inference from cloud requests. No general usage-reporting opt-out was identified in the [server settings](https://github.com/ollama/ollama/blob/f15458bf676886a48e2d8792f8cf6735fae19794/envconfig/config.go). For a local-only install, merge [the Boolean](server.json) into the server user's `~/.ollama/server.json` or set [OLLAMA_NO_CLOUD=1](https://github.com/ollama/ollama/blob/f15458bf676886a48e2d8792f8cf6735fae19794/envconfig/config.go#L452-L462) on the daemon.

This disables cloud inference and web search, so it is intentionally excluded from shared defaults. It does not block model downloads or third-party clients. After restart check only for `Ollama cloud disabled: true` in startup output.
