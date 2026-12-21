resource "network" "main" {
  subnet = "10.0.5.0/24"
}

resource "vm" "workstation" {
  image {
    # Published image, as <team-slug>/<image-name>:<tag>. Replace the team slug.
    name = "docker-se/sbx-desktop:v3"
  }

  resources {
    cpu    = 16
    memory = 16384
  }

  network {
    id     = resource.network.main.meta.id
  }

  # The image already has GNOME, autologin, sbx and the `learner` user (see
  # image/build-image.sh). This script only adds the demo codebase that Part 2 opens
  # in VS Code: OWASP Juice Shop (MIT licensed, deliberately insecure, ~56 MB).
  # Idempotent, and a failed clone never blocks the lab.
  startup_script = <<-EOF
    #!/bin/bash
    DEST=/home/learner/juice-shop
    if [ ! -d "$DEST/.git" ]; then
      command -v git >/dev/null || { apt-get update -qq && apt-get install -y -qq git; }
      timeout 300 runuser -u learner -- git clone --depth 1 -q \
        https://github.com/juice-shop/juice-shop.git "$DEST" \
        || echo "juice-shop clone failed; clone it manually from the prep page"
    fi
    exit 0
  EOF
}
