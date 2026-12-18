resource "network" "main" {
  subnet = "10.0.5.0/24"
}

resource "vm" "workstation" {
  image {
    # Published image, as <team-slug>/<image-name>:<tag>. Replace the team slug.
    name = "docker-se/sbx-desktop:v1"
  }

  resources {
    cpu    = 8
    memory = 8192
  }

  network {
    target = resource.network.main
    id     = resource.network.main.meta.id
  }

  # The image already has GNOME, autologin, sbx and the `learner` user (see
  # image/build-image.sh), so no startup_script is needed unless you add
  # per-session setup.
}
