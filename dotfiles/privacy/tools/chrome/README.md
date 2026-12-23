# Google Chrome on desktop

For a personal install, go to **Settings → You and Google → Google services**.
Turn off [Help improve Chrome's features and performance](https://support.google.com/chrome/answer/96817?hl=en)
for usage and crash reporting. Also turn off [Make searches and browsing better](https://support.google.com/chrome/answer/95440?hl=en)
where available to limit sharing of page URLs. Reopen settings to verify.

For managed browsers, merge [managed.json](managed.json) into mandatory policy.
[On Linux](https://support.google.com/chrome/a/answer/9027408?hl=en), use an admin-controlled JSON file in
`/etc/opt/chrome/policies/managed/`. Avoid duplicate keys across files. Both values are JSON booleans.

- [`MetricsReportingEnabled`](https://github.com/chromium/chromium/blob/0f29239b9adf6679e73943d384cc399db2039a69/components/policy/resources/templates/policy_definitions/Miscellaneous/MetricsReportingEnabled.yaml)
  set to `false` disables usage and crash reports browser-wide (Chrome 8+). Restart required.
- [`UrlKeyedAnonymizedDataCollectionEnabled`](https://github.com/chromium/chromium/blob/0f29239b9adf6679e73943d384cc399db2039a69/components/policy/resources/templates/policy_definitions/Miscellaneous/UrlKeyedAnonymizedDataCollectionEnabled.yaml)
  set to `false` disables URL-keyed anonymized collection per profile (Chrome 69+).

Fully relaunch Chrome and search for each key in `chrome://policy`. Verify `false` and an OK status
without exporting the policy list. These controls leave normal browsing and other services active.
No browser env equivalent was verified. [Chrome DevTools MCP](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/a14ac44b81cbfbdd98be13913bcfa86859a15a2c/README.md#usage-statistics)
has independent usage reporting. Its opt-out doesn't configure Chrome. Checked 2026-12-19.
