resource "terminal" "term" {
  target = resource.vm.workstation
  shell  = "/bin/bash"
  user   = "learner"
}

# Don't put the desktop in two tabs. One display has one viewer, and opening
# it elsewhere takes it over.
resource "virtual_desktop" "desktop" {
  target = resource.vm.workstation
}
