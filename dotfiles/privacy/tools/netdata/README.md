# Netdata Agent

Place an empty, agent-readable file named `.opt-out-from-anonymous-statistics` in the agent's user configuration directory before startup. [Netdata 2.13.1](https://github.com/netdata/netdata/blob/bf5685b8a47d644dbee923d28f950a1311b4f365/src/daemon/analytics.c#L1541-L1557) checks readability. From that directory as the agent user, `test -r .opt-out-from-anonymous-statistics` should exit successfully.

Alternatively merge [this entry](compose.yaml) into the agent service only. Any nonempty `DISABLE_TELEMETRY` value opts out, including `0`. Keep this generic name out of shared environments. The switch covers anonymous agent statistics, independently of metrics streaming and cloud connections.
