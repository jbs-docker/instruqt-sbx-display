resource "page" "prepare" {
  title = "Get ready (before the customer joins)"
  file  = "instructions/01-prepare.md"

  activities = {
    flags_enabled = resource.task.flags_enabled
  }
}

resource "page" "intro" {
  title = "Opening: why agents need a safe place to work"
  file  = "instructions/02-intro.md"
}

resource "page" "claude_workflow" {
  title = "Part 1: The agent workflow in a sandbox"
  file  = "instructions/03-claude-workflow.md"

  activities = {
    claude_sandbox = resource.task.claude_sandbox
  }
}

resource "page" "vscode" {
  title = "Part 2: VS Code in a sandbox"
  file  = "instructions/04-vscode.md"

  activities = {
    vscode_running = resource.task.vscode_running
    workspace_file = resource.task.workspace_file
  }
}

resource "page" "beyond" {
  title = "Part 3: Beyond VS Code"
  file  = "instructions/05-beyond.md"
}

resource "page" "wrapup" {
  title = "Wrap up and clean up"
  file  = "instructions/06-wrapup.md"
}
