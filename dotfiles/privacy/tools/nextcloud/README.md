# Nextcloud

For the optional Usage survey app, leave **Send usage survey monthly** unchecked under **Usage survey** in administration settings. It defaults off. The [app template](https://github.com/nextcloud/survey_client/blob/9110ab02f34c1733a866cfcdbb6773751143d413/templates/admin.php#L16-L32) also offers a separate manual submission. Avoid **Send new report now** when verifying.

The [checkbox reflects the monthly job](https://github.com/nextcloud/survey_client/blob/9110ab02f34c1733a866cfcdbb6773751143d413/lib/Settings/AdminSettings.php#L45-L54). Reopen settings to confirm its state without revealing prior reports. This covers [survey data](https://github.com/nextcloud/survey_client/blob/9110ab02f34c1733a866cfcdbb6773751143d413/README.md) only. No server-wide environment switch was established. Checked the survey app source on 2026-12-19.
