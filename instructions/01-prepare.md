# Get ready: do this before your conversation

**Time:** about 10 minutes. Do it ahead and rehearse the flow. Do the steps in the **Sandbox Terminal** tab. There is a second tab, **Sandbox --display Terminal**, for the VS Code sandbox in Part 2.

## What to expect: timing

| Step | Expected time |
|------|---------------|
| Lab start (from clicking Start until the desktop and terminals are ready) | about **3 minutes 30 seconds** |
| This preparation | about 10 minutes |
| First start of the VS Code sandbox (VS Code is installed inside it the first time) | about **10 minutes** |

Plan around the two waits:

- **Start the lab early.** Click Start at least 20 minutes before the conversation. That covers the lab start, the preparation, and a buffer.
- **Start VS Code early too.** Launch it in the **Sandbox --display Terminal** tab as soon as step 3 is done (step 4 has the command). The 10-minute install then runs while you finish the rest.

## 1. Sign in

```
sbx login
```

This prints a link and a code. Open the link and sign in with your Docker account.

- You may see a warning that no keychain was found and the token is stored on disk. That's expected in this lab VM.
- You may see a `snapshot refresh failed` warning. It has been harmless in testing. Run `sbx ls` once to confirm it clears.

> **Do not paste API keys into the lab's environment settings. Anything stored there is readable by anyone with a terminal in the lab.**

## 2. Turn on the display feature

`--display` is experimental, so it's off by default. In the **Sandbox Terminal** tab:

```
sbx settings set platform.allowExperimentalFeatures true
```

```
sbx settings set feature.sandbox-display true
```

<instruqt-task id="flags_enabled"></instruqt-task>

> **Tell the customer, if it comes up:** the display option is experimental today. Position it as an early look at where sandboxes are heading, not a finished product.


## 3. Check the demo code is there

Part 2 opens a real codebase in VS Code, [OWASP Juice Shop](https://github.com/juice-shop/juice-shop). It's cloned into `~/juice-shop` automatically when the lab starts. Confirm:

```
ls ~/juice-shop | head; ls -l ~/fake.env
```

`~/fake.env` is a file of fake secrets, created at lab start for the isolation demo in Part 2. It's outside the project folder on purpose.

If the folder is missing (for example, the lab VM couldn't reach GitHub at boot), clone it yourself:

```
git clone --depth 1 https://github.com/juice-shop/juice-shop.git ~/juice-shop
```

It's about 56 MB and clones in seconds. Juice Shop is deliberately insecure. It's a security training app, so never deploy it.

## 4. Plan for the customer - Prep the VSCode sbx

**Skip the wait.** Before the call, open the **Sandbox --display Terminal** tab and run the launch command from Part 2 there. Leave it running. Part 2 then starts with VS Code already open. 

The first launch of VS Code in Part 2 takes about **10 minutes**, because VS Code is installed inside the sandbox the first time. The lab itself takes about **3 minutes 30 seconds** to start, so allow for both.

```
cd ~/juice-shop
sbx run shell --display --kit docker.io/sbx/vscode:latest --name vscode-demo .
```

Select **Next** when the customer has joined, to start the opening.