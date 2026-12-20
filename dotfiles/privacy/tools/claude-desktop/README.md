# Claude Desktop

## Standard app

For a consumer account, turn off **Settings → Privacy → Help Improve our AI models** and
reopen the panel to confirm. This [excludes chats and coding sessions from future training runs](https://privacy.claude.com/en/articles/12109829-how-do-i-change-my-model-improvement-privacy-settings).
Training already underway and safety review are exceptions.
[Thumbs feedback can share the whole conversation for training](https://privacy.claude.com/en/articles/10023580-is-my-data-used-for-model-training).
[Commercial use](https://privacy.claude.com/en/articles/7996868-is-my-data-used-for-model-training) defaults to no training, with separate feedback and opt-ins.

The [standard app policy list](https://support.claude.com/en/articles/12622667-enterprise-configuration-for-claude-desktop)
doesn't document an app-wide analytics or crash opt-out. Account preferences and
[Claude Code session settings](https://code.claude.com/docs/en/desktop#managed-settings) have different scopes.
No general Desktop env key was verified.

## Managed third-party inference only

For an existing **Claude Desktop on 3P** deployment running sessions on the device,
merge [third-party-managed.json](third-party-managed.json) into the active managed JSON object.
On Linux this is [`/etc/claude-desktop/managed-settings.json`](https://claude.com/docs/third-party/claude-desktop/configuration-format#the-linux-configuration-file).
Preserve provider settings and required ownership and permissions. A new managed file can override local configuration.
Keep this fragment out of the standard app's connector config.

- [`disableNonessentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialtelemetry)
  blocks product analytics. It can also stop bundled Claude Code plugin auto-updates and other nonessential requests.
- [`disableEssentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disableessentialtelemetry)
  blocks crash, error and performance reports. Local crash logs can remain and [support becomes manual](https://claude.com/docs/third-party/claude-desktop/telemetry#essential-telemetry).

Both are booleans since 1.2581.0. After relaunch, check only these two values in the
[configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration).
For [console or bootstrap deployments](https://claude.com/docs/third-party/claude-desktop/telemetry#where-the-telemetry-keys-apply),
check the controlling source. Provider traffic continues. Owners can separately turn off
[Report desktop usage to this organization](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics#stop-reporting-and-delete-usage-data)
under **Desktop 3P → Telemetry & updates**.
If you also configure a collector via `otlpEndpoint`, the separate JSON field
[`"otlpTracesEnabled": false`](https://claude.com/docs/third-party/claude-desktop/configuration#otlptracesenabled)
keeps task and Code traces off (1.22209.0+). Other collector logs and metrics can still flow.
Checked 2026-12-19.
