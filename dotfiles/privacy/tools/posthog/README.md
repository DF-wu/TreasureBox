# PostHog clients

These are controls for application authors. The checked clients expose no common environment opt-out for unrelated applications.

- **Browser 1.467.2** — merge [the default](options.json) into the options passed to `posthog.init` before capture. For existing consent use [posthog.opt_out_capturing()](https://github.com/PostHog/posthog-js/blob/f404a5a70cbb1ac1fddf6fc7d3a16db76e6b384c/packages/browser/src/posthog-core.ts#L5293-L5341) and check `posthog.has_opted_out_capturing()`. [Default consent](https://github.com/PostHog/posthog-js/blob/f404a5a70cbb1ac1fddf6fc7d3a16db76e6b384c/packages/browser/src/posthog-core.ts#L4023-L4031) does not overwrite a prior choice. Avoid cookieless collection modes, which can continue sending events after rejection. Prior recordings may still flush.
- **Python 8.19.1** — pass [disabled=True](https://github.com/PostHog/posthog-python/blob/7e9009942691e233c381c35992b2de3d56d9ea3c/posthog/client.py#L1305-L1317) when constructing each client. Check `client.disabled`. This also affects [API requests](https://github.com/PostHog/posthog-python/blob/7e9009942691e233c381c35992b2de3d56d9ea3c/posthog/client.py#L1398-L1406), including feature flags.

If the application needs no PostHog traffic, skip SDK initialization. A browser opt-out cannot control independent server-side capture.
