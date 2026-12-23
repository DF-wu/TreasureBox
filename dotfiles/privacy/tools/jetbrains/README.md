# JetBrains IDEs

In IntelliJ IDEA 2026.3, open **Settings → Appearance & Behavior → System Settings → Data Sharing**.
Clear the following where available, then reopen the panel to verify. Check release and EAP builds separately.
[JetBrains documents different defaults and edition limits](https://www.jetbrains.com/help/idea/settings-usage-statistics.html#configure_data_sharing).

- **Send anonymous usage statistics** covers feature and action reports.
- **Send error reports to JetBrains automatically** covers internal IDE errors.
- **Send detailed code-related data** can include full AI prompts, code and responses for product improvement
  and training. [AI Assistant still sends requests and context to the selected model](https://www.jetbrains.com/help/ai-assistant/how-we-handle-your-code-and-data.html).
  Review [license and organization rules](https://www.jetbrains.com/legal/docs/terms/product_data_collection/) and provider terms separately.

For a repeatable upload opt-out on compatible IntelliJ Platform builds, merge
[statistics.vmoptions](statistics.vmoptions) via [Help → Edit Custom VM Options](https://www.jetbrains.com/help/idea/tuning-the-ide.html).
Keep other options intact, remove conflicting definitions of this property and restart the IDE.
Check that the active custom options contain the single line. The UI consent state can differ.

The [platform send check](https://github.com/JetBrains/intellij-community/blob/67246fc3d104490b69fc94448af0ac78a498a0b9/platform/statistics/src/com/intellij/internal/statistic/utils/StatisticsUploadAssistant.java#L25-L40)
[reads a boolean JVM property](https://github.com/JetBrains/intellij-community/blob/67246fc3d104490b69fc94448af0ac78a498a0b9/platform/statistics/src/com/intellij/internal/statistic/utils/StatisticsUploadAssistant.java#L153-L155).
This implementation detail only blocks statistics routed through that check. Local event recording,
error reports, detailed AI data and third-party plugins have separate controls. No suite-wide env key
was verified. Checked 2026-12-19.
