# AI libraries and inference services

Checked against the linked upstream versions on 2026-12-19. Set process variables before imports, including in worker processes. Restart existing interpreters. For containers, follow the [service instructions](../services/).

- **Usage and error reporting** — [Hugging Face Hub and Transformers](../hugging-face/) · [Gradio](../gradio/) · [CrewAI](../crewai/) · [vLLM](../vllm/) · [LiteLLM Proxy](../litellm/)
- **Tracing and test uploads** — [FastMCP](../fastmcp/) · [Model Context Protocol SDKs](../mcp/) · [OpenAI Agents SDK](../openai-agents/) · [Vercel AI SDK](../vercel-ai-sdk/) · [LangChain and LangSmith](../langsmith/) · [Langfuse](../langfuse/)
- **Model and chat services** — [Ollama](../ollama/) · [Open WebUI](../open-webui/) · [LibreChat](../librechat/)
- **Storage and application analytics** — [Chroma](../chroma/) · [Qdrant](../qdrant/) · [Meilisearch](../meilisearch/) · [PostHog clients](../posthog/)

Tracing can include prompts and tool arguments. Disabling it also affects intentional observability. Skip those settings where traces are required. Check the specific flag or effective option on each page before sending any requests. Avoid debug logs, payload captures and environment dumps.

Usage opt-outs do not prevent inference, downloads, tool requests or manual feedback. Review the selected provider's account controls for retention and model training separately.
