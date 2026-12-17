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

resource "task" "vscode_running" {
  description = "Launch VS Code in a sandbox"

  config {
    target = resource.vm.workstation
  }

  condition "vscode_process" {
    description = "The vscode-demo sandbox is running VS Code"
    check {
      script          = "scripts/check_vscode.sh"
      failure_message = "Run the `sbx run shell --display ...` command from the Terminal tab and wait for VS Code to appear."
    }
  }
}

resource "task" "workspace_file" {
  description = "Create a file in the sandbox workspace"

  config {
    target = resource.vm.workstation
  }

  condition "hello_file" {
    description = "hello.txt exists in the workspace"
    check {
      script          = "scripts/check_workspace.sh"
      failure_message = "Create hello.txt in the my-project folder from VS Code's terminal."
    }
  }
}
