resource "layout" "main" {
  column {
    width = "35"
    instructions {}
  }
  column {
    width = "65"

    tab "desktop" {
      title  = "VS Code Desktop"
      target = resource.virtual_desktop.desktop
    }
    tab "terminal" {
      title  = "Terminal"
      target = resource.terminal.term
    }
  }
}
