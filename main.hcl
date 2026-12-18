resource "lab" "main" {
  title       = "Run VS Code in a Docker Sandbox with --display"
  description = "Launch VS Code inside a Docker Sandbox microVM with sbx --display and see it on the desktop, isolated from the host."
  layout      = resource.layout.main

  # Default is 15 min; also check the idle settings in the lab reference.
  settings {
    timelimit {
      duration = "1h"
    }
  }

  content {
    chapter "launch" {
      title = "Launch VS Code in a sandbox"

      page "why" {
        reference = resource.page.why
      }
      page "enable" {
        reference = resource.page.enable
      }
      page "launch" {
        reference = resource.page.launch
      }
      page "explore" {
        reference = resource.page.explore
      }
      page "finish" {
        reference = resource.page.finish
      }
    }
  }

  icon = "assets/icon-104vyw0.jpg"
}
