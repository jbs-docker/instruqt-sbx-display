# Part 2: The same safe room, in the tool developers live in

**Time:** about 10 minutes, plus the first-start wait. 

**Where:** start in the **Sandbox --display Terminal** tab, then move to **VS Code Desktop**. 

**The point:** safety doesn't have to mean "go use a different tool."

**The code:** this part uses [OWASP Juice Shop](https://github.com/juice-shop/juice-shop), a real web application of about 1,500 files. It's cloned into `~/juice-shop` when the lab starts. It's *deliberately* insecure, which is why it's a good example here.

Say:
> A lot of developers don't live in a terminal. They live in an editor, with their extensions, their debugger, their shortcuts. If we ask them to give that up to be safe, they won't. They'll find a way around us.
>
> So we do something different. We let the editor run inside the sandbox and show its window on the developer's screen.

In the **Sandbox --display Terminal** tab:

```
cd ~/juice-shop
sbx run shell --display --kit docker.io/sbx/vscode:latest --name vscode-demo .
```

What the command says, in plain terms:

| Part | In plain terms |
|------|----------------|
| `--display` | Draw this sandbox's windows on my screen |
| `--kit docker.io/sbx/vscode:latest` | Add VS Code to the sandbox |
| `--name vscode-demo` | Give it a name |
| `.` | The folder to share |

Say:
> **Important:** the display option can only be chosen when a sandbox is created. It can't be added to a running one.

Switch to the **VS Code Kit (GitHub)** tab. It opens `vscode.yaml` in a new browser window. GitHub doesn't allow itself to be embedded, so switch back to the lab when you're done.
Say:
> This file is the whole recipe for adding VS Code to a sandbox. It's called a kit. It's short, it's readable, and it lives in a normal repository, so it can be reviewed and versioned like any other code. 
> The display option can also be used for other Linux applications. Build a kit like this to provide this trust and security to other uses - We'll dig into this more after looking at VSCode.

Scroll through it and point at four things:

| In the file | What to say |
|-------------|-------------|
| `network-policy`, with a list of hosts | "The kit says exactly which websites it needs: package sources and Microsoft's download servers. Nothing else. A security team can read that list in a minute." |
| `lifecycle`, `install` | "This is the installation step. It adds VS Code from Microsoft's official package repository. That's what we're waiting for." |
| `lifecycle`, `startup` | "And this opens the project in VS Code when the sandbox starts, running as an ordinary user, not as an administrator." |
| `agent-context` | "It even tells an AI agent how the editor is set up, so an agent working in the same sandbox knows what's there." |

Say:
> Think about what that means at scale. A new developer joins. They don't spend a day installing tools. They start a sandbox with the right tools already defined. Every developer gets the same setup, and it's the one you approved.

Other points to make during the wait:

- **Consistency:** the tools are defined once and every developer gets the same result.
- **Clean machines:** nothing to uninstall, nothing left over, fewer "works on my machine" problems.
- **Security review:** one short file to review instead of hundreds of laptops.

<instruqt-task id="vscode_running"></instruqt-task>

## The familiar interface, with real code

Switch to the **VS Code Desktop** tab. The kit opens the shared folder for you.
Say:
> This is VS Code. Same editor, same look. Nothing here tells the developer they're working in a sandbox, apart from what we're about to check.

In the file explorer:

1. **Show the size of the project.** Open the `routes`, `models` and `frontend` folders.
Say:
> A real application. A web front end, a server, a database layer. This is the kind of project a developer opens every day.

2. **Open `AGENTS.md`** in the project's top-level folder.
Say:
> Look at the file name. We have a rulebook for AI assistants. A rulebook is a request. A sandbox is a boundary. You want both: the project says how an agent *should* behave, and the sandbox limits what it *can* do.

## Prove it's isolated

Open VS Code's terminal (**Terminal → New Terminal**) and run these one at a time:

```
hostname
```
Say:
> This is the sandbox's name, not the workstation's. VS Code is running in a different machine from the one I'm sitting at.

```
ls /run/display
```
Say:
> This is the pipe the window is drawn through. It's the single path from the sandbox to the screen.

```
curl -sS -m 10 https://example.com
```
Say:
> Now I'll ask the sandbox to reach an arbitrary website. The kit only listed a few. This one isn't on the list.

Now try to read a secret that lives on the workstation. First, in the **Sandbox Terminal** tab (outside any sandbox; type `exit` first if it's still inside one), show that it exists:

```
cat ~/fake.env
```
Say:
> This is a file of secrets on the developer's machine: an API key and a database password. They're fake, but pretend they're real. It sits next to the project, not inside it.

Then, in VS Code's terminal inside the sandbox:

```
cat /home/learner/fake.env
```

```
find / -name fake.env 2>/dev/null
```
Say:
> Not found. The sandbox can't see it. I shared one folder, the project, and nothing else. The same is true for an AI agent working in here: it can't read what it can't see.

*(The secret is deliberately kept out of the project folder. Anything you put inside the shared folder is visible to the sandbox. That's why the folder you share matters.)*

In VS Code, create a new file called `notes.txt` in the top-level folder, type a line such as `Reviewed the login code`, and save it.
Say:
> I saved a file inside the sandbox. Let's see if it's on the real machine.

Switch to the **Sandbox Terminal** tab. If it's still inside a sandbox from Part 1, type `exit` first so you're back on the workstation. Then run:

```
cat ~/juice-shop/notes.txt
```
Say:
> There it is. Edits go to the shared folder, so the work is safe to keep and the sandbox is safe to throw away.

<instruqt-task id="workspace_file"></instruqt-task>

## Land it

- **No trade-off:** the familiar editor and the safety boundary, together.
- **Nothing installed on the workstation:** the tools live in the sandbox.
- **Transparent:** the kit is a short file that says what it installs and what it can reach.
- **Work is kept, risk is not:** the project folder persists; the environment is disposable.

Select **Next** to widen the picture.
