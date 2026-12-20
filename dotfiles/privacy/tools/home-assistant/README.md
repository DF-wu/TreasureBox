# Home Assistant

Decline optional sharing during onboarding. Under [Settings → System → Analytics](https://www.home-assistant.io/integrations/analytics/#changing-or-disabling-analytics), verify every option is off, including diagnostics. Disabling takes effect immediately.

[Core 2026.12.2 preferences](https://github.com/home-assistant/core/blob/9bb855bb1b7c3ac0427c71e3f6a77af9b6a27dcd/homeassistant/components/analytics/analytics.py#L256-L265) also include snapshots where available. [Supervisor diagnostics can affect the initial state](https://github.com/home-assistant/core/blob/9bb855bb1b7c3ac0427c71e3f6a77af9b6a27dcd/homeassistant/components/analytics/analytics.py#L302-L316). Recheck the UI without posting a report or editing internal storage. Devices, cloud integrations and companion apps have independent data flows.
