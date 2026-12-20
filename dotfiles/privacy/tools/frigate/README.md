# Frigate

The [0.18.4 telemetry schema](https://github.com/blakeblackshear/frigate/blob/e0780014718b952771387a121e2efa1d3b6638d4/frigate/config/telemetry.py) covers system and GPU statistics, bandwidth measurement and a version check. None of those fields establishes a vendor usage-reporting opt-out.

Compare the installed schema before applying any telemetry recipe. Leave these fields unchanged for this purpose. Check [statistics publishing](https://github.com/blakeblackshear/frigate/blob/e0780014718b952771387a121e2efa1d3b6638d4/frigate/stats/emitter.py) and any external integrations separately.
