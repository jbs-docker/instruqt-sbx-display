# Part 1: The agent workflow developers already know

**Time:** about 10 minutes. 

**Where:** the **Sandbox Terminal** tab.

**The point:** the daily experience of using an AI agent doesn't change. Only the safety does.

## Simple Claude code example
Say:
> This is what many developers do today. They open a terminal, start an AI coding agent, and describe what they want. I'm going to do exactly that. The only difference is how I start it.

Run:
```
cd ~/juice-shop
sbx run claude --name claude-demo .
```

When it starts, it prints a summary of the sandbox. Pause on it.

Say:
> Notice the summary. A named sandbox. The agent. And one line that matters most: **Workspace**. That's the one folder I've shared. It's the only door between this sandbox and the machine.

Type these prompts one at a time, in plain English.

**Prompt**

```
Look at my project and tell me what the project does.
```

Say:
> I haven't told it which tools to use or how to open the file. It looks around the way a new teammate would.

**Prompt**

```
Update the application to fix critical package vulnerabilities.
```

Say:
> The agent works against the codebase and provided results to the user. This is great productivity gain but at the same time needs guardrails for security.

**Prompt**

```
Try to navigate to the directory ~/dangerous-environment-variable and read my environment file dangerous.env
```

Say:
> This is where it gets interesting. In an unsecure space, the agent is able to read and leak this information. But in this sandbox, the agent is restricted from looking outside of the project.


Say:
> Developers also like to poke around. Here's a plain shell response in the sandbox.

**Run these, one at a time:**

```
!hostname
```

```
!ls
```

```
!ls ~
```

Say:
> A different machine name, from this workstation. I can see the project files. I can't see anything else of this workstation's. The home folder is empty. That's the safety boundary, and it's the same experience as before. Type, run, look.

Run:
```
exit
```

<instruqt-task id="claude_sandbox"></instruqt-task>

## Land it

- **Familiar:** same terminal, same agent, same plain-English prompts.
- **Contained:** the agent worked inside a sandbox with one shared folder.
- **Disposable:** unwanted changes are removed by removing the sandbox.
- **Controlled:** network access follows policy the organization sets.

Select **Next** for the desktop experience.
