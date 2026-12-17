# Enable the display feature

`--display` is experimental, so it is off by default. Turn it on with two settings.

Open the **Terminal** tab and run:

```
sbx settings set platform.allowExperimentalFeatures true
```

```
sbx settings set feature.sandbox-display true
```

> **Note:** This is an experimental feature. It needs `sbx` v0.56.0 or later.

When both commands succeed, select **Check** below.

<instruqt-task id="flags_enabled"></instruqt-task>
