resource "terminal" "term" {
  target = resource.vm.workstation
  shell  = "/bin/bash"

  # sbx state is per user, and the check scripts read `learner`'s state, so the
  # Terminal tab must run as learner, not root.
  user              = "learner"
  group             = "learner"
  working_directory = "/home/learner"
}

# Don't put the desktop in two tabs. One display has one viewer, and opening
# it elsewhere takes it over.
resource "virtual_desktop" "desktop" {
  target = resource.vm.workstation
}
