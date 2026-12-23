# New API

Checked 2026-12-19 against QuantumNous/new-api.

**Leave both tracking IDs unset.** The [stock Compose file](https://github.com/QuantumNous/new-api/blob/bd900c868ca578dbb1316288233fa86cacea929d/docker-compose.yml#L52-L54) comments them out. The Go server [injects scripts at startup](https://github.com/QuantumNous/new-api/blob/bd900c868ca578dbb1316288233fa86cacea929d/main.go#L224-L235) into the [embedded page](https://github.com/QuantumNous/new-api/blob/bd900c868ca578dbb1316288233fa86cacea929d/web/index.html#L31-L37). Visitors' browsers run them. No frontend rebuild is needed for this path.

Remove `UMAMI_WEBSITE_ID` and `GOOGLE_ANALYTICS_ID` from the service environment and any [loaded .env](https://github.com/QuantumNous/new-api/blob/bd900c868ca578dbb1316288233fa86cacea929d/main.go#L319-L329), or apply [compose.fragment.yaml](compose.fragment.yaml) as a Compose override to force empty strings. The [two checks](https://github.com/QuantumNous/new-api/blob/bd900c868ca578dbb1316288233fa86cacea929d/main.go#L276-L317) accept empty as off. `false` and `0` are nonempty. Clearing only `UMAMI_SCRIPT_URL` selects the default script when the ID is present.

After recreating the service with the new environment, check an unauthenticated page in a clean browser. This console expression should return `true` without printing IDs or URLs.

```js
!document.querySelector('script[data-website-id], script[src*="googletagmanager.com/gtag/js"]')
```

This checks the built-in tags only. Custom frontends, proxy requests and provider data policies are separate.
