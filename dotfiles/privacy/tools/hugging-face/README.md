# Hugging Face Hub and Transformers

Set `HF_HUB_DISABLE_TELEMETRY=1` before Python imports the Hub. The [Hub 2.8.0 switch](https://github.com/huggingface/huggingface_hub/blob/50c3c02af95b705e7e0a56cca35aaf9b7b49de62/docs/source/en/package_reference/environment_variables.md#L173-L178) covers libraries using [send_telemetry](https://github.com/huggingface/huggingface_hub/blob/50c3c02af95b705e7e0a56cca35aaf9b7b49de62/src/huggingface_hub/utils/_telemetry.py#L62-L70) and Xet transfer performance reports. [Gradio](../gradio/) calls the [underlying sender directly](https://github.com/huggingface/huggingface_hub/blob/50c3c02af95b705e7e0a56cca35aaf9b7b49de62/src/huggingface_hub/utils/_telemetry.py#L95-L116). Set its own flag as well.

[Transformers 5.27.1](https://github.com/huggingface/transformers/blob/7c10499824af65dad91c0f7e0122ab6282d5994c/src/transformers/utils/hub.py#L204-L218) uses the Hub flag. Its user agent can still include versions and a session ID. [Hub headers](https://github.com/huggingface/huggingface_hub/blob/50c3c02af95b705e7e0a56cca35aaf9b7b49de62/src/huggingface_hub/utils/_headers.py#L176-L197), downloads, uploads and hosted inference still carry request metadata. Provider retention and training policies are separate.

Check the [imported flag](https://github.com/huggingface/huggingface_hub/blob/50c3c02af95b705e7e0a56cca35aaf9b7b49de62/src/huggingface_hub/constants.py#L245-L250) in a fresh interpreter without making a Hub request.

```sh
python -c 'from huggingface_hub import constants; print(constants.HF_HUB_DISABLE_TELEMETRY is True)'
```
