# Sub2API

Checked 2026-12-19 against Wei-Shaw/sub2api.

No gateway-wide outbound analytics or crash-report switch was found in the [deployment options](https://github.com/Wei-Shaw/sub2api/blob/fd2cd2e02eb9d99059b4f32a175a044f060eb21f/deploy/config.example.yaml), [browser entry](https://github.com/Wei-Shaw/sub2api/blob/fd2cd2e02eb9d99059b4f32a175a044f060eb21f/frontend/index.html) or [frontend startup](https://github.com/Wei-Shaw/sub2api/blob/fd2cd2e02eb9d99059b4f32a175a044f060eb21f/frontend/src/main.ts). The [usage dashboard API](https://github.com/Wei-Shaw/sub2api/blob/fd2cd2e02eb9d99059b4f32a175a044f060eb21f/frontend/src/api/usage.ts) and [operations monitoring](https://github.com/Wei-Shaw/sub2api/blob/fd2cd2e02eb9d99059b4f32a175a044f060eb21f/deploy/config.example.yaml#L1005-L1011) serve the operator. Turning them off would not establish an outbound opt-out.

**Account side effect.** [OAuth refresh](https://github.com/Wei-Shaw/sub2api/blob/fd2cd2e02eb9d99059b4f32a175a044f060eb21f/backend/internal/service/token_refresh_service.go#L1209-L1214) can attempt to change [ChatGPT training preferences](https://github.com/Wei-Shaw/sub2api/blob/fd2cd2e02eb9d99059b4f32a175a044f060eb21f/backend/internal/service/openai_privacy_service.go#L38-L86) or [Antigravity user settings](https://github.com/Wei-Shaw/sub2api/blob/fd2cd2e02eb9d99059b4f32a175a044f060eb21f/backend/internal/service/antigravity_privacy_service.go#L17-L66). These operations can fail. The stored `privacy_mode` records a result and does not control gateway telemetry or prevent model requests.

Verify the relevant preference in the provider's own account UI. Avoid triggering a token refresh as a test or exporting account records.
