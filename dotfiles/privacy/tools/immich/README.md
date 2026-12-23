# Immich

[Immich 4.0.0](https://github.com/immich-app/immich/blob/5442733f593aea9b5e826e476fc23ec2e21408da/server/src/repositories/config.repository.ts#L246-L256) resolves `IMMICH_TELEMETRY_INCLUDE` and `IMMICH_TELEMETRY_EXCLUDE` into metric groups. The [Prometheus exporter](https://github.com/immich-app/immich/blob/5442733f593aea9b5e826e476fc23ec2e21408da/server/src/repositories/telemetry.repository.ts#L66-L84) serves metrics for scraping.

Check whether a metrics listener and scraper were configured. No vendor usage opt-out was established from these settings. Leave them unchanged for this purpose. This finding does not cover mobile clients, remote machine learning or other integrations.
