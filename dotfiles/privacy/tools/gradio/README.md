# Gradio

Set `GRADIO_ANALYTICS_ENABLED=False` in the app process. [Gradio 6.34.0](https://github.com/gradio-app/gradio/blob/9482133f6e64dfa87af9af30e16c01a877c60395/gradio/analytics.py#L42-L68) checks for the exact string `True` to enable analytics. This gates [launch events](https://github.com/gradio-app/gradio/blob/9482133f6e64dfa87af9af30e16c01a877c60395/gradio/analytics.py#L106-L122) and [error reports](https://github.com/gradio-app/gradio/blob/9482133f6e64dfa87af9af30e16c01a877c60395/gradio/analytics.py#L253-L265). Set `analytics_enabled=False` on [Blocks](https://github.com/gradio-app/gradio/blob/9482133f6e64dfa87af9af30e16c01a877c60395/gradio/blocks.py#L1394-L1401) too if the app explicitly supplies that argument.

Verify that `gradio.analytics.analytics_enabled()` returns `False` before launch. Share links, app callbacks and inference traffic remain separate.
