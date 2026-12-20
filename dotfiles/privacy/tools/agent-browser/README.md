# agent-browser

Checked 2026-12-19 against Vercel Labs’ [agent-browser 0.45.1](https://github.com/vercel-labs/agent-browser/blob/d0f06133e8e30f699c6ac7d435e4dd04c899beea/package.json).
No supported CLI product analytics or crash-report opt-out was found in the
[configuration reference](https://github.com/vercel-labs/agent-browser/blob/d0f06133e8e30f699c6ac7d435e4dd04c899beea/docs/content/docs/configuration.mdx),
[JSON schema](https://github.com/vercel-labs/agent-browser/blob/d0f06133e8e30f699c6ac7d435e4dd04c899beea/agent-browser.schema.json), [flag and environment parser](https://github.com/vercel-labs/agent-browser/blob/d0f06133e8e30f699c6ac7d435e4dd04c899beea/cli/src/flags.rs)
or [launcher](https://github.com/vercel-labs/agent-browser/blob/d0f06133e8e30f699c6ac7d435e4dd04c899beea/bin/agent-browser.js). This kit supplies no setting for it.
Browser, site and provider traffic can still occur.

- The [flow recorder’s telemetry markers](https://github.com/vercel-labs/agent-browser/blob/d0f06133e8e30f699c6ac7d435e4dd04c899beea/cli/src/native/flow/mod.rs#L46-L117)
  classify page requests for replay. They do not block a site’s analytics.
- The [Chromium launcher](https://github.com/vercel-labs/agent-browser/blob/d0f06133e8e30f699c6ac7d435e4dd04c899beea/cli/src/native/cdp/chrome.rs#L617-L635) includes
  `--metrics-recording-only`. Do not assume the same launch options for an
  attached browser or a [remote provider](https://github.com/vercel-labs/agent-browser/blob/d0f06133e8e30f699c6ac7d435e4dd04c899beea/cli/src/native/providers.rs).
- Browsing sends requests to sites. [Dashboard AI Chat](https://github.com/vercel-labs/agent-browser/blob/d0f06133e8e30f699c6ac7d435e4dd04c899beea/docs/content/docs/dashboard.mdx#ai-chat)
  sends requests through a model gateway. Check provider retention and training
  terms separately. Leave remote providers and chat unused for local-only tasks.

**Verify** with `agent-browser --version` and `agent-browser --help`. Compare
the installed release’s options with its [published schema](https://agent-browser.dev/schema.json).
No browser session, page capture or private config dump is needed.
