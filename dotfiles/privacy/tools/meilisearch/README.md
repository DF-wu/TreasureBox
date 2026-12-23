# Meilisearch

Set `MEILI_NO_ANALYTICS=true` on the search service or merge [the top-level Boolean](config.toml) into its TOML file. [Meilisearch 1.60.2](https://github.com/meilisearch/meilisearch/blob/d53dc89c573471dacbc6e4d4d95cdac19b47507e/crates/meilisearch/src/option.rs#L246-L255) then [skips its Segment client](https://github.com/meilisearch/meilisearch/blob/d53dc89c573471dacbc6e4d4d95cdac19b47507e/crates/meilisearch/src/analytics/mod.rs#L133-L144). Search calls, webhooks and configured embedders remain independent.

Check the effective service environment or [TOML key](https://github.com/meilisearch/meilisearch/blob/d53dc89c573471dacbc6e4d4d95cdac19b47507e/config.toml#L23). A setting on a chat frontend alone cannot configure a separate search process.
