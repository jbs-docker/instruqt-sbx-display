resource "layout" "main" {
  column {
    width = "72"

    tab "terminal" {
      target = resource.terminal.term
      title  = "Terminal"
    }

    tab "desktop" {
      target = resource.virtual_desktop.desktop
      title  = "VS Code Desktop"
    }
  }

  column {
    width = "28"

    instructions {
      title = "Instructions"
    }
  }
}
