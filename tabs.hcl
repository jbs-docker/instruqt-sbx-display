resource "terminal" "term" {
  target = resource.vm.workstation
  shell  = "/bin/bash"

  # sbx state is per user, and the check scripts read `learner`'s state, so the
  # Terminal tab must run as learner, not root.
  user              = "learner"
  group             = "learner"
  working_directory = "/home/learner"
}

# A second terminal, so the presenter can keep the Claude sandbox (Sandbox Terminal) and
# the VS Code sandbox (Sandbox --display Terminal) attached at the same time.
resource "terminal" "term2" {
  target = resource.vm.workstation
  shell  = "/bin/bash"

  user              = "learner"
  group             = "learner"
  working_directory = "/home/learner"
}

# GitHub sends X-Frame-Options: deny, so it can't be embedded in a tab. Opening in a
# new window is the only option that works.
resource "external_website" "kit_repo" {
  url                = "https://github.com/docker/sbx-kits-contrib/blob/main/vscode/vscode.yaml"
  open_in_new_window = true
}

# Don't put the desktop in two tabs. One display has one viewer, and opening
# it elsewhere takes it over.
resource "virtual_desktop" "desktop" {
  target = resource.vm.workstation
}
