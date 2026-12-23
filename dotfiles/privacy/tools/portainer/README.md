# Portainer

Skip `--no-analytics`. [Portainer CE 2.45.6](https://github.com/portainer/portainer/blob/1036679ff41d5899c7ea7bbb86ec2c2fbbb901a9/api/cli/cli.go#L198-L204) retains it for migration and explicitly warns that it has no effect.

No equivalent opt-out was identified in the [general settings guide](https://docs.portainer.io/admin/settings/general) or [settings update schema](https://github.com/portainer/portainer/blob/1036679ff41d5899c7ea7bbb86ec2c2fbbb901a9/api/http/handler/settings/settings_update.go). Check the edition and version before relying on an older recipe. This does not establish whether all reporting is absent. No startup change or test submission is required.
