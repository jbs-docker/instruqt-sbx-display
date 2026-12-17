# Why `--display`?

Docker Sandboxes run an agent and everything it starts inside a microVM, away from your host. That works well for command-line tools. It gets harder when the thing you want to run is a graphical app.

The `--display` flag fixes that. The sandbox runs the app, and the window is drawn on your desktop. The app and its dependencies stay inside the microVM. You only see the pixels.

In this lab you will:

1. Enable the experimental display feature.
2. Launch VS Code inside a sandbox and see it on the desktop.
3. Check that it is isolated from the host: its own hostname, its own network policy, and a workspace you chose to share.
4. Clean up.

> **Heads up:** `--display` is experimental. Flags and behavior can change between `sbx` releases.

Select **Next** to begin.
