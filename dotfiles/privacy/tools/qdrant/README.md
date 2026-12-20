# Qdrant

Set [`QDRANT__TELEMETRY_DISABLED=true`](https://qdrant.tech/documentation/ops-configuration/usage-statistics/) on the server, or merge [the top-level Boolean](config.yaml) into `config/config.yaml`. [Environment overrides](https://github.com/qdrant/qdrant/blob/f3b7a4fba9f7876d436d11018c106e1f2f14e926/src/settings.rs#L440-L466) apply last. The [1.20.4 switch](https://github.com/qdrant/qdrant/blob/f3b7a4fba9f7876d436d11018c106e1f2f14e926/src/main.rs#L395-L410) gates developer reporting and is also passed to the panic hook.

After restarting, look only for [Telemetry reporting disabled](https://github.com/qdrant/qdrant/blob/f3b7a4fba9f7876d436d11018c106e1f2f14e926/src/main.rs#L710-L716). Local telemetry endpoints and normal client traffic remain available. Avoid dumping the telemetry response.
