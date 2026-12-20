# Vercel AI SDK

Merge [the options](telemetry.json) into each `generateText` options object. In [ai 7.1.15](https://github.com/vercel/ai/blob/2c0eaadde765c073535dfe668dbcea3e1dc56c0c/packages/ai/src/generate-text/generate-text.ts#L378-L394), `telemetry` replaces the deprecated `experimental_telemetry` alias. [Registered integrations run by default](https://github.com/vercel/ai/blob/2c0eaadde765c073535dfe668dbcea3e1dc56c0c/packages/ai/src/telemetry/telemetry-options.ts#L22-L45).

Verify the final options have `telemetry.isEnabled === false` after any object spreads. The [dispatcher](https://github.com/vercel/ai/blob/2c0eaadde765c073535dfe668dbcea3e1dc56c0c/packages/ai/src/telemetry/create-telemetry-dispatcher.ts#L123-L144) then skips local and global integrations. Separate callbacks, gateway requests and model calls remain active.
