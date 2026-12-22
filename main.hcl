resource "lab" "main" {
  title       = "Docker Sandboxes --display"
  description = "Run an application (VS Code) inside Docker Sandboxes. Keep the familiar workflow and gain sandbox trust with the display option. This lab takes 3:30 to start and there is a 10 minute setup for the VSCode sbx. Please plan accordingly."
  layout      = resource.layout.main

  # Default is 15 min. 2h covers the first-start wait (~10 min) plus the full talk track.
  # Also check the idle settings in the lab reference.
  settings {
    timelimit {
      duration = "2h"
    }
  }

  content {
    chapter "talk_track" {
      title = "Docker Sandboxes talk track"

      page "prepare" {
        reference = resource.page.prepare
      }
      page "intro" {
        reference = resource.page.intro
      }
      page "claude_workflow" {
        reference = resource.page.claude_workflow
      }
      page "vscode" {
        reference = resource.page.vscode
      }
      page "beyond" {
        reference = resource.page.beyond
      }
      page "wrapup" {
        reference = resource.page.wrapup
      }
    }
  }

  icon = "assets/icon-104vyw0.jpg"
}
