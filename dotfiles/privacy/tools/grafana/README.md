# Grafana

Set `GF_ANALYTICS_REPORTING_ENABLED=false` on the server or merge [the INI setting](grafana.ini) into the existing `[analytics]` section of the custom configuration. [Grafana 13.4.0](https://github.com/grafana/grafana/blob/4382f47d9e675888cc1d547a3c6dd559b255a358/conf/defaults.ini#L433-L450) sends usage counters daily by default. [Environment names](https://github.com/grafana/grafana/blob/4382f47d9e675888cc1d547a3c6dd559b255a358/pkg/setting/setting.go#L1298-L1306) map to the [Boolean setting](https://github.com/grafana/grafana/blob/4382f47d9e675888cc1d547a3c6dd559b255a358/pkg/setting/setting.go#L1732-L1736).

Check only the effective reporting setting after restart. Separately configured [browser analytics](https://github.com/grafana/grafana/blob/4382f47d9e675888cc1d547a3c6dd559b255a358/conf/defaults.ini#L458-L504), data sources and tracing remain independent.
