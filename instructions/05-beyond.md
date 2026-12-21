# Part 3: VS Code is the example, not the limit

**Time:** about 5 minutes. 

**Where:** no demo needed. This is a conversation.

**The point:** the display option isn't a VS Code feature. It's a way to run *any* app with a window, safely, on someone's screen. VS Code is just the one we picked because everyone knows it.

Say:
> What you saw is a pattern. An application runs inside a sandbox. Its window appears on the user's screen. The app, its dependencies, and anything it does stay in the sandbox. VS Code is packaged as one "kit", which you can see again on the **VS Code Kit (GitHub)** tab. The same idea applies to other apps.
>
> Let me share a few places this could matter. I'd like to hear which of them sounds like your world.

## Ideas to discuss

These are ideas to explore with the customer. They show where the pattern applies. They aren't commitments about what ships.

| Idea | The situation | The value |
|------|---------------|-----------|
| **Agents that use a screen** | An AI agent opens a browser or app, clicks and types to test what it built | The agent's clicking is confined to the sandbox, and a person can watch it work |
| **Testing web and desktop apps** | Developers or QA run a real browser or GUI against a build | Clean, repeatable environment each time, thrown away after |
| **Opening things you don't trust** | A vendor's demo app, an unfamiliar installer, a suspicious attachment | Run it in a window that can't reach the rest of the machine |
| **Day-one onboarding** | New hires or contractors need a full, approved toolset | A working environment in minutes, identical for everyone |
| **Contractors and BYOD** | Outside developers on devices you don't manage | They work in a controlled window, and your code and tools stay inside it |

## Land it

> The first question was how to let an agent work without giving it everything. The second was how to do it without making developers change their tools. The third is how far this goes. We think the answer is: any application a team needs, packaged once, run safely anywhere.

## Notes for you

- Capture which ideas get a reaction.
- If the customer names an app, ask what it needs to run (operating system, dependencies, access to what data). That's the start of a kit: a short file listing what to install, what to start, and which websites it may reach.
- Keep the experimental status honest. Frame this as a way to shape what comes next.

Select **Next** to wrap up.
