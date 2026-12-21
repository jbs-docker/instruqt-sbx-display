resource "layout" "main" {
  column {
    width = "72"

    tab "terminal" {
      target = resource.terminal.term
      title  = "Sandbox Terminal"
    }

    tab "terminal2" {
      target = resource.terminal.term2
      title  = "Sandbox --display Terminal"
    }

    tab "desktop" {
      target = resource.virtual_desktop.desktop
      title  = "VS Code Desktop"
    }

    tab "kit" {
      target = resource.external_website.kit_repo
      title  = "VS Code Kit (GitHub)"
    }
  }

  column {
    width = "28"

    instructions {
      title = "Instructions"
    }
  }
}
