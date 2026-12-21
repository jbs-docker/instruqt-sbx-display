resource "task" "flags_enabled" {
  description = "Enable the experimental display feature"

  config {
    target = resource.vm.workstation
  }

  condition "display_flag" {
    description = "feature.sandbox-display is true"
    check {
      script          = "scripts/check_flags.sh"
      failure_message = "Run both `sbx settings set` commands."
    }
  }
}

resource "task" "claude_sandbox" {
  description = "Run the Claude agent in a sandbox"

  config {
    target = resource.vm.workstation
  }

  condition "agent_work" {
    description = "The claude-demo sandbox exists and the agent wrote a script"
    check {
      script          = "scripts/check_claude.sh"
      failure_message = "Run `sbx run claude --name claude-demo .` in ~/sales-demo, then ask the agent to write report.py."
    }
  }
}

resource "task" "vscode_running" {
  description = "Launch VS Code in a sandbox"

  config {
    target = resource.vm.workstation
  }

  condition "vscode_process" {
    description = "The vscode-demo sandbox is running VS Code"
    check {
      script          = "scripts/check_vscode.sh"
      failure_message = "Run the `sbx run shell --display ...` command from ~/juice-shop in the Sandbox --display Terminal tab and wait for VS Code to appear."
    }
  }
}

resource "task" "workspace_file" {
  description = "Create a file in the sandbox workspace"

  config {
    target = resource.vm.workstation
  }

  condition "notes_file" {
    description = "notes.txt exists in the shared juice-shop folder"
    check {
      script          = "scripts/check_workspace.sh"
      failure_message = "In VS Code, create notes.txt in the top-level juice-shop folder and save it."
    }
  }
}
