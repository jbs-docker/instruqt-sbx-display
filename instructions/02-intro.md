# Opening: AI that does real work needs a safe place to work

**Time:** about 3 minutes. **Goal:** get the customer to agree on the problem before you show anything.

## The story in three parts

| Part | What you show | The message |
|------|---------------|-------------|
| 1. Terminal | An AI coding agent working in a sandbox | Same workflow developers like, with a safety net |
| 2. Desktop | VS Code running inside a sandbox | Safe doesn't mean giving up familiar tools |
| 3. Beyond | Other apps that could run this way | This is a pattern, not a one-off |

Total time: about 30 minutes, plus questions.

## Say it

AI coding agents are changing from tools that *suggest* code to tools that *do* things. They run commands, install software, and change files. That's where the productivity comes from.

It's also where the risk comes from. On a developer's laptop, an agent acts with that developer's access: their files, their credentials, their network. One bad instruction, or one bad package, and the agent has reached places nobody intended.

## Make it simple

Think of the agent as a very fast contractor. You'd give a contractor a desk and the project files. You wouldn't hand over the keys to the whole building.

Docker Sandboxes is that desk. Each agent works in its own small, disposable virtual machine. It sees only the folder you share with it. What it does there stays there.

## What to point out in the lab

You are looking at a stand-in for a developer's workstation. The **Sandbox Terminal** and **Sandbox --display Terminal** tabs are the developer's terminals: one for the agent in Part 1, one for VS Code in Part 2. The **VS Code Desktop** tab is the developer's screen. The **VS Code Kit (GitHub)** tab is for Part 2, when you show how an app is packaged.

Everything the agent does happens *inside* a sandbox on that workstation. The sandbox is the safe room.

## Land it

- **Trust by default.** The agent gets the project, not the machine.
- **No new habits.** Developers keep the agent and the editor they already use.
- **Easy to adopt.** One command starts a sandbox.

Select **Next** to start Part 1.