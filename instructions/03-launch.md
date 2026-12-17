# Launch VS Code in a sandbox

Create a project folder, then start a sandbox with a display and the VS Code kit.

In the **Terminal** tab, run:

```
mkdir -p ~/my-project && cd ~/my-project
sbx run shell --display --kit docker.io/sbx/vscode:latest --name vscode-demo .
```

What the command does:

| Part | Meaning |
|------|---------|
| `shell` | The agent type. It needs no model API key. |
| `--display` | Draws the sandbox's windows on this desktop. |
| `--kit docker.io/sbx/vscode:latest` | Installs and starts VS Code in the sandbox. |
| `--name vscode-demo` | Names the sandbox so you can find it later. |
| `.` | Shares the current folder as the workspace. |

> **Important:** `--display` only works when the sandbox is created. You can't add it to an existing sandbox. If you need to change it, remove the sandbox and create it again.

> **The first run takes a while.** The kit installs VS Code the first time it starts, so expect a wait of a minute or more. The terminal will look quiet. That's normal.

When it's ready, switch to the **VS Code Desktop** tab. VS Code should be open there.

<instruqt-task id="vscode_running"></instruqt-task>
