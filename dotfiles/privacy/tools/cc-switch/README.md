# CC Switch

Checked 2026-12-19. No app-wide outbound analytics or crash-upload opt-out was evident in either implementation below. This kit proposes no setting for CC Switch.

- **Desktop 4.0.59** — The [settings model](https://github.com/farion1231/cc-switch/blob/v4.0.59/src-tauri/src/settings.rs#L550-L815) and [usage dashboard](https://github.com/farion1231/cc-switch/blob/v4.0.59/README.md#L416-L420) cover local session scans and cost accounting. [Frontend errors](https://github.com/farion1231/cc-switch/blob/v4.0.59/src/lib/frontendLogger.ts#L299-L326) go to the logger. The [panic hook](https://github.com/farion1231/cc-switch/blob/v4.0.59/src-tauri/src/panic_hook.rs#L1-L42) writes a local crash file.
- **CC-Switch CLI 5.13.0** — The separate [CLI and daemon](https://github.com/SaladDay/cc-switch-cli/blob/v5.13.0/README.md#L490-L521) report token counts in the dashboard. Its [settings](https://github.com/SaladDay/cc-switch-cli/blob/v5.13.0/src-tauri/src/settings.rs#L524-L625) and [local usage import](https://github.com/SaladDay/cc-switch-cli/blob/v5.13.0/README.md#L150-L165) do not establish a vendor analytics feed. The [CLI's tests](https://github.com/SaladDay/cc-switch-cli/blob/v5.13.0/src-tauri/src/live/floor.rs#L247-L260) identify `DISABLE_TELEMETRY` as a downstream client preference.

[Provider routing, quota requests and cloud sync](https://github.com/farion1231/cc-switch/blob/v4.0.59/README.md#L390-L433) can still send data. Managed tools have their own telemetry, and provider retention and training policies still apply.

**Verify** the product and version in About or with `cc-switch --version`. Review the matching settings model when upgrading. Keep crash logs, database exports and provider configuration out of public reports.
