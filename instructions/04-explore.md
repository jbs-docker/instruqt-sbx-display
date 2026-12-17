# Prove it's isolated

VS Code is running inside the microVM. Check it from the inside.

In the **VS Code Desktop** tab, open VS Code's terminal (**Terminal → New Terminal**) and run each command.

## 1. A different machine

```
hostname
```

The name is the sandbox's, not the lab VM's. Compare it with the hostname in the **Terminal** tab.

## 2. The display socket

```
ls /run/display
```

This is how the sandbox draws its windows on the desktop. It's the only path from the sandbox to your screen.

## 3. The network policy

```
curl -sS -m 10 https://example.com
```

This host isn't on the sandbox's allow list, so the request is blocked. Read the error. It tells you which policy stopped it.

## 4. Write to the workspace

The workspace is the one folder you shared with the sandbox. Create a file in it:

```
cd ~/my-project   # or wherever VS Code opened the workspace
echo "hello from the sandbox" > hello.txt
```

The file appears on the lab VM too, because the folder is shared. Nothing else from the VM is visible to the sandbox.

<instruqt-task id="workspace_file"></instruqt-task>
