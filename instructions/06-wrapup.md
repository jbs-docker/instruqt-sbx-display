# Wrap up: recap, next steps, and clean-up

**Time:** about 3 minutes.

## Recap

> Three things to remember.
>
> **One: agents are most useful when they can act, and most risky for the same reason.** A sandbox gives the agent a place to act without access to everything else.
>
> **Two: developers don't have to change how they work.** The same agent in the terminal. The same editor on the screen. The only new thing is one command at the start.
>
> **Three: this goes beyond editors.** Any app a team needs can be packaged once and run safely, in a window, anywhere.

## Propose a next step

Pick the one that fits the conversation.

- **A pilot:** a few developers, one real project, two weeks. 
- **A kit conversation:** choose one GUI tool the customer wishes they could roll out safely, and scope what it takes to package it.

## Clean up

Stop and remove the sandboxes from this session. If **Sandbox --display Terminal** is still attached to the VS Code sandbox, leave it. Run these in the **Sandbox Terminal** tab, and type `exit` first if that tab is still inside a sandbox:

```
sbx stop claude-demo && sbx rm claude-demo
```

If a name isn't found, run `sbx ls` to see what exists and remove those by name.

## Presenter checklist for next time

- Rehearse once, end to end.
- Start the lab at least 20 minutes early: about 3 minutes 30 seconds for the lab to start, about 10 minutes of preparation, and about 10 minutes for the first VS Code sandbox start (launch it early so it runs while you prepare).
- Don't put credentials in the lab's environment settings.

Select **Finish** to end the lab.

<instruqt-completion></instruqt-completion>
