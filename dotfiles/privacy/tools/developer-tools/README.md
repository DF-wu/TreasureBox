# Developer tools

Checked 2026-12-19 against vendor documentation and linked source revisions. Set variables before the installer or process starts. GUI launchers, build runners and child shells must inherit them. Use only the rows for installed tools. Each fragment supplies individual fields to merge while keeping other values intact.

These choices apply to the tools themselves. Package downloads, vulnerability checks, remote builds, application instrumentation and manually submitted reports have separate data flows. They do not change provider account sharing or training preferences.

## SDKs and package managers

| Tool | Setting | Scope and source |
| --- | --- | --- |
| .NET SDK | `DOTNET_CLI_TELEMETRY_OPTOUT=1` | [SDK installation event, CLI usage and CLI exception details](https://learn.microsoft.com/en-us/dotnet/core/tools/telemetry). Set before installation. |
| PowerShell | `POWERSHELL_TELEMETRY_OPTOUT=1` | [PowerShell 7 telemetry](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_telemetry?view=powershell-7.5). Set in the parent environment. A profile runs too late for startup. Modules can report independently. |
| vcpkg | `VCPKG_DISABLE_METRICS=1` | [Package manager usage and failures](https://learn.microsoft.com/en-us/vcpkg/about/privacy). [Presence disables metrics](https://learn.microsoft.com/en-us/vcpkg/users/config-environment). |
| GitHub CLI | `GH_TELEMETRY=false` | [Command telemetry](https://cli.github.com/manual/gh_help_environment). Overrides `DO_NOT_TRACK` and the [saved value](https://github.com/cli/cli/blob/c74e78b8edd6d50cc41e4db2be4865513e43ee9b/internal/telemetry/telemetry.go#L103-L144). Alternatively merge [this setting](gh.fragment.yml) into [config.yml](https://raw.githubusercontent.com/cli/go-gh/trunk/pkg/config/config.go) using the [disabled enum](https://cli.github.com/manual/gh_config). |
| Homebrew | `HOMEBREW_NO_ANALYTICS=1` | [Anonymous usage analytics](https://docs.brew.sh/Analytics). Analytics debug mode still sends. |
| Bun | `DO_NOT_TRACK=1` | [Automatic crash uploads](https://bun.com/docs/runtime/environment-variables), on by default on macOS and Windows. This convention also affects [other participating tools](https://turborepo.dev/docs/telemetry). Scope it to Bun if desired. |
| Yarn Modern | `YARN_ENABLE_TELEMETRY=0` | [Periodic usage reports](https://github.com/yarnpkg/berry/blob/195744d1cae6ff97a12374f0d8c1694f6b7ef8a5/packages/docusaurus/docs/advanced/04-technical/telemetry.mdx). Verified for [4.19.0](https://github.com/yarnpkg/berry/blob/195744d1cae6ff97a12374f0d8c1694f6b7ef8a5/packages/yarnpkg-cli/package.json) via [environment mapping](https://yarnpkg.com/configuration/yarnrc), [setting](https://github.com/yarnpkg/berry/blob/195744d1cae6ff97a12374f0d8c1694f6b7ef8a5/packages/yarnpkg-core/sources/Configuration.ts#L555-L560) and [boolean parser](https://github.com/yarnpkg/berry/blob/195744d1cae6ff97a12374f0d8c1694f6b7ef8a5/packages/yarnpkg-core/sources/miscUtils.ts#L530-L551). Alternatively merge [this field](yarn.fragment.yml) into `.yarnrc.yml`. Check support before applying to other majors. |
| fastlane | `FASTLANE_OPT_OUT_USAGE=1` | [Action usage metrics](https://docs.fastlane.tools/#metrics) use this [opt-out check](https://github.com/fastlane/fastlane/blob/55bcaf6e4a8760b658fe1e3ec9266c93bc02093c/fastlane_core/lib/fastlane_core/analytics/analytics_session.rb#L49-L61) and [truth parser](https://github.com/fastlane/fastlane/blob/55bcaf6e4a8760b658fe1e3ec9266c93bc02093c/fastlane_core/lib/fastlane_core/env.rb). |

## Framework and build commands

| Tool | Setting | Scope and source |
| --- | --- | --- |
| Next.js | `NEXT_TELEMETRY_DISABLED=1` | [Framework usage](https://nextjs.org/telemetry), independent of Vercel CLI. |
| Turborepo | `TURBO_TELEMETRY_DISABLED=1` | [CLI usage](https://turborepo.dev/docs/telemetry). Remote caching remains available. |
| Astro | `ASTRO_TELEMETRY_DISABLED=1` | [Astro CLI usage](https://astro.build/telemetry/). |
| Nuxt | `NUXT_TELEMETRY_DISABLED=1` | [Nuxt telemetry module](https://raw.githubusercontent.com/nuxt/telemetry/main/README.md). Alternatively merge only the [telemetry property](nuxt.fragment.ts) into the existing `defineNuxtConfig` object. |
| Angular CLI | `NG_CLI_ANALYTICS=false` | [Environment parser](https://github.com/angular/angular-cli/blob/655425f6d07553cd48618f3e3a494d7b222667f6/packages/angular/cli/src/utilities/environment-options.ts#L9-L47) and [analytics check](https://github.com/angular/angular-cli/blob/655425f6d07553cd48618f3e3a494d7b222667f6/packages/angular/cli/src/analytics/analytics.ts#L119-L131). Alternatively merge [cli.analytics](angular.fragment.json) into [angular.json](https://angular.dev/reference/configs/workspace-config). |
| Gatsby | `GATSBY_TELEMETRY_DISABLED=1` | [Usage and build error statistics](https://www.gatsbyjs.com/docs/telemetry/). |
| Expo CLI | `EXPO_NO_TELEMETRY=1` | [Anonymous CLI usage](https://docs.expo.dev/more/expo-cli/). The detach flag only changes how events are sent. |
| Prisma unified CLI | `PRISMA_DISABLE_TELEMETRY=1` | [Anonymous command events](https://www.prisma.io/docs/cli/telemetry). Prefer the environment setting. In [8.0.0-rc.45](https://github.com/prisma/prisma-cli/blob/d8a64389c94d2bd5fc2a886d367851601ca11a5a/packages/prisma/package.json), the [environment overrides the saved setting](https://github.com/prisma/prisma-cli/blob/d8a64389c94d2bd5fc2a886d367851601ca11a5a/packages/cli-engine/src/telemetry/gating.ts#L54-L83). Alternatively merge [this field](prisma.fragment.json) in the [user file](https://github.com/prisma/prisma-cli/blob/d8a64389c94d2bd5fc2a886d367851601ca11a5a/packages/cli-engine/src/telemetry/user-config.ts#L20-L90) identified by `prisma telemetry status`. |

## Native controls and common traps

- **Visual Studio on Windows** — choose **Help → Privacy → Privacy Settings → No** for [optional diagnostics](https://learn.microsoft.com/en-us/visualstudio/ide/visual-studio-experience-improvement-program?view=visualstudio). Required diagnostics remain. Report a Problem is a separate submission.
- **WinGet** — merge [this JSON field](winget.fragment.json) into the settings opened by `winget settings`. [The setting](https://learn.microsoft.com/en-us/windows/package-manager/winget/settings) suppresses WinGet events that Windows could forward. The [schema](https://aka.ms/winget-settings.schema.json) requires a boolean.
- **Anaconda** — only with `anaconda-anon-usage`, merge [this key](condarc.fragment.yml) into [.condarc](https://docs.conda.io/projects/conda/en/latest/user-guide/configuration/use-condarc.html). [Disabling the plugin's identifying tokens](https://github.com/anaconda/anaconda-anon-usage/blob/0be13604f8fcb3c5e863ca6a32660fa65f41a0f7/README.md#L152-L169) still leaves the [plugin version](https://github.com/anaconda/anaconda-anon-usage/blob/0be13604f8fcb3c5e863ca6a32660fa65f41a0f7/anaconda_anon_usage/tokens.py#L326-L355) in requests.
- **Go 1.23+** defaults to local counters. [go telemetry local](https://go.dev/doc/telemetry) returns an opted-in installation to local-only mode. `GOTELEMETRY` reports the mode and is read-only.
- **Flutter** — [flutter --disable-analytics](https://docs.flutter.dev/reference/crash-reporting) stops usage and crash reporting. Flutter sends one opt-out event.
- **Prisma 7.2.0** uses [Checkpoint](https://raw.githubusercontent.com/prisma/prisma/7.2.0/packages/cli/src/utils/checkpoint.ts). Its `CHECKPOINT_DISABLE=1` skips the request used for [update information](https://raw.githubusercontent.com/prisma/prisma/7.2.0/packages/cli/src/CLI.ts) and can [affect other tools](https://raw.githubusercontent.com/hashicorp/go-checkpoint/master/check.go). Keep it out of the shared environment.
- **npm and pnpm** — found no general usage telemetry opt-out in the [npm 12 configuration](https://docs.npmjs.com/cli/v12/using-npm/config/) or [pnpm settings](https://pnpm.io/settings). Keep registry security audits enabled. Neither audit nor update flags serve as analytics controls.

## Verify privately

With installed commands, check `brew analytics state` for disabled, `go telemetry` for local or off, and `yarn config get enableTelemetry` for false on supported versions. Check only the state locally. Prisma status can include a private path. For a single inherited setting, use `test "$GH_TELEMETRY" = false` in a POSIX shell or `$env:GH_TELEMETRY -ceq 'false'` in PowerShell. These tests confirm configuration only. Avoid debug logs, event previews and full environment dumps.
