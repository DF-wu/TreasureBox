# Tailscale

Disabling [client log uploads](https://tailscale.com/docs/features/logging#opt-out-of-client-logging)
per device can make technical support unavailable. Skip this key if you need that support.

Merge `TS_NO_LOGS_NO_SUPPORT=true` from [tailscaled.env](tailscaled.env) into the **daemon's** environment.
Running the `tailscale` CLI from an opted-out shell won't reconfigure an existing service.

- On Linux, the [upstream systemd unit](https://github.com/tailscale/tailscale/blob/v1.106.7/cmd/tailscaled/tailscaled.service#L7-L9)
  reads `/etc/default/tailscaled`. Preserve its other entries.
- On Windows, use `%ProgramData%\Tailscale\tailscaled-env.txt`. Its [parser accepts comment lines](https://github.com/tailscale/tailscale/blob/v1.106.7/envknob/envknob.go#L669-L682).
- On Linux or with the open-source macOS daemon, `--no-logs-no-support` is equivalent.
  The flag doesn't apply to either macOS GUI build. See [platform instructions](https://tailscale.com/docs/features/logging.md).

Plan for connectivity interruption before restarting the daemon. On v1.106.7,
[the boolean](https://github.com/tailscale/tailscale/blob/v1.106.7/envknob/envknob.go#L480-L484)
[disables uploads](https://github.com/tailscale/tailscale/blob/v1.106.7/logpolicy/logpolicy.go#L720-L724).
Check only for the [disabled-logging message](https://github.com/tailscale/tailscale/blob/v1.106.7/logpolicy/logpolicy.go#L651-L654)
from the latest startup. On [systemd 257+](https://www.freedesktop.org/software/systemd/man/latest/journalctl.html#-I), a match prints only `confirmed`. No match is inconclusive.

```sh
journalctl -u tailscaled --invocation=0 --no-pager 2>/dev/null | grep -Fq 'You have disabled logging.' && echo confirmed
```

Local logs, peer and control traffic, other devices, [network flow logs and server audit logs](https://tailscale.com/docs/features/logging#network-flow-logs)
are separate. Checked 2026-12-19.
