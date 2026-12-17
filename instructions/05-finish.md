# Clean up and finish

Close VS Code, then in the **Terminal** tab stop and remove the sandbox:

```
sbx stop vscode-demo
```

```
sbx rm vscode-demo
```

## What you did

- Enabled the experimental `--display` feature.
- Launched VS Code in a microVM with `sbx run shell --display --kit docker.io/sbx/vscode:latest`.
- Saw it on the desktop while it ran in its own machine, with its own network policy and only the workspace you shared.

## Next steps

- Try another kit with `--display`.
- Read the Docker Sandboxes docs for network policy and kits.

Select **Finish** to end the lab.

<instruqt-completion></instruqt-completion>
