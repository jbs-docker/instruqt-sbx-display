resource "page" "why" {
  title = "Why --display?"
  file  = "instructions/01-why.md"
}

resource "page" "enable" {
  title = "Enable the display feature"
  file  = "instructions/02-enable.md"

  activities = {
    flags_enabled = resource.task.flags_enabled
  }
}

resource "page" "launch" {
  title = "Launch VS Code in a sandbox"
  file  = "instructions/03-launch.md"

  activities = {
    vscode_running = resource.task.vscode_running
  }
}

resource "page" "explore" {
  title = "Prove it's isolated"
  file  = "instructions/04-explore.md"

  activities = {
    workspace_file = resource.task.workspace_file
  }
}

resource "page" "finish" {
  title = "Clean up and finish"
  file  = "instructions/05-finish.md"
}
