# Visual Studio Code

Checked 2026-12-19 against Microsoft VS Code 1.151.1.

1. Open **Preferences → Open User Settings (JSON)** and merge [settings.json](settings.json). The [application setting](https://github.com/microsoft/vscode/blob/1.151.1/src/vs/platform/telemetry/common/telemetryService.ts#L338-L365) `telemetry.telemetryLevel` takes the string `"off"`. This disables [usage, error and crash reporting and usage-based experimentation](https://code.visualstudio.com/docs/configure/telemetry).
2. On desktop, open **Preferences → Configure Runtime Arguments** and check [`argv.json`](argv.json). Merge the boolean `"enable-crash-reporter": false` if necessary. Preserve other fields, including any generated ID. [Electron reads this flag before the window opens](https://github.com/microsoft/vscode/blob/1.151.1/src/mainImpl.ts#L86-L98). VS Code [writes it from the effective telemetry level](https://github.com/microsoft/vscode/blob/1.151.1/src/vs/code/electron-main/app.ts#L1853-L1893), so the user setting matters even if you set the flag manually. Fully quit and reopen the app.

**Verify** that Settings shows **Off** for `@id:telemetry.telemetryLevel` and the runtime flag stays false after restart. Check for an organization policy if the value differs. There is no need to generate a crash, copy an ID or export logs.

[Extensions with independent telemetry](https://code.visualstudio.com/docs/configure/telemetry#_extensions-and-telemetry) may ignore the editor setting. Review each extension separately, including [GitHub Copilot](../github-copilot/). Online services, manual issue submissions and provider data-use preferences remain separate.
