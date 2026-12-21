#!/bin/bash
# Provision an Ubuntu 24.04 VM for the display-lab: GNOME on Wayland with
# autologin, spice-vdagent, sbx, and a `learner` user in the kvm group.
#
# How to use it (Instruqt image builder):
#   1. Building blocks -> Images -> Create image. Base image: System > ubuntu:24.04
#      (22.04 does not work: Docker's apt repo has no docker-sbx package for jammy)
#      (the managed image already carries the Instruqt agent). Machine: Large (8 vCPU,
#      16 GB) is comfortable for a desktop install. Disk: 40 GB or more; the size is
#      baked into the image and the root filesystem never grows in the lab.
#   2. In the builder's Terminal panel: `sudo bash build-image.sh` (paste it or drop
#      it in with the Editor panel). Take a Checkpoint first so you can roll back.
#   3. Check the Display panel: GNOME should be up, logged in as `learner`.
#   4. Publish as a new image (team-slug/sbx-desktop, tag v1).
#
# The build session lasts 2 hours and is reclaimed after 15 minutes idle.
# Publishing clears the machine ID, SSH host keys and cloud-init state for you.
# Untested; the sbx install and the spice unit names are the likeliest things to need a tweak.
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root (sudo $0)" >&2
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive
LEARNER=learner

log() { printf '\n==> %s\n' "$*"; }

# --- 0. Preflight -----------------------------------------------------------
# Docker's apt repo publishes docker-sbx for Ubuntu 24.04 (noble) but not 22.04
# (jammy), so fail now rather than after the long GNOME install.
. /etc/os-release
if [ "${VERSION_ID:-}" != "24.04" ]; then
  echo "ERROR: this VM is ${PRETTY_NAME:-unknown}; docker-sbx needs Ubuntu 24.04." >&2
  echo "       Start a new build session on the ubuntu:24.04 base image." >&2
  exit 1
fi

# sbx runs microVMs, so the VM needs nested virtualization.
log "Checking for /dev/kvm"
if [ -e /dev/kvm ]; then
  echo "/dev/kvm present"
else
  echo "WARNING: /dev/kvm is missing. sbx microVMs will not start on this VM." >&2
  echo "         Continuing, but check nested virtualization support first." >&2
fi

# --- 1. Desktop -------------------------------------------------------------
# Minimal GNOME instead of ubuntu-desktop-minimal to keep the image small.
# Epiphany (GNOME Web) is a deb, so no snap is needed for the `sbx login` browser.
# Deliberately NOT installing network-manager or gnome-control-center: they can
# take over networking from the cloud-provided netplan/networkd config.
log "Installing GNOME"
apt-get update
apt-get install -y --no-install-recommends \
  dbus-x11 \
  gdm3 gnome-shell gnome-session gnome-terminal nautilus gnome-text-editor \
  xwayland xdg-utils dconf-cli \
  epiphany-browser adwaita-icon-theme fonts-cantarell fonts-dejavu-core \
  spice-vdagent \
  sudo curl ca-certificates gnupg iproute2 git

# --- 2. sbx -----------------------------------------------------------------
# --display needs sbx v0.56.0 or later.
log "Installing sbx"
curl -fsSL https://get.docker.com | SBX=1 sh
command -v sbx >/dev/null || { echo "sbx not found after install" >&2; exit 1; }
sbx version || true

# --- 3. Learner user --------------------------------------------------------
log "Creating ${LEARNER}"
getent group kvm >/dev/null || groupadd -r kvm
if ! id "$LEARNER" >/dev/null 2>&1; then
  useradd -m -s /bin/bash "$LEARNER"
fi
usermod -aG kvm,sudo "$LEARNER"
echo "${LEARNER} ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/${LEARNER}"
chmod 0440 "/etc/sudoers.d/${LEARNER}"

# Skip the GNOME first-run wizard.
install -d -o "$LEARNER" -g "$LEARNER" "/home/${LEARNER}/.config"
touch "/home/${LEARNER}/.config/gnome-initial-setup-done"
chown "$LEARNER:$LEARNER" "/home/${LEARNER}/.config/gnome-initial-setup-done"

# Shells that start outside the GNOME session (Instruqt's Terminal tab runs under
# the Instruqt agent) have no display variables, and `sbx run --display` then fails
# with "failed to run sandbox container". Import them from the user manager, where
# GNOME publishes them. Does nothing when no desktop session is running yet, and is
# skipped in GNOME Terminal, which already has WAYLAND_DISPLAY set.
BASHRC="/home/${LEARNER}/.bashrc"
if ! grep -q 'display-lab: session environment' "$BASHRC" 2>/dev/null; then
  cat >> "$BASHRC" <<'EOF'

# display-lab: session environment for shells outside the GNOME session
if [ -z "${WAYLAND_DISPLAY:-}" ] && [ -d "/run/user/$(id -u)" ]; then
  export XDG_RUNTIME_DIR="/run/user/$(id -u)"
  eval "$(systemctl --user show-environment 2>/dev/null \
    | grep -E '^(DISPLAY|WAYLAND_DISPLAY|XAUTHORITY|XDG_CURRENT_DESKTOP|XDG_SESSION_TYPE|XDG_SESSION_DESKTOP|DBUS_SESSION_BUS_ADDRESS)=' \
    | sed 's/^/export /')"
  export DBUS_SESSION_BUS_ADDRESS="${DBUS_SESSION_BUS_ADDRESS:-unix:path=${XDG_RUNTIME_DIR}/bus}"
fi
EOF
  chown "$LEARNER:$LEARNER" "$BASHRC"
fi

# --- 4. GDM: Wayland + autologin --------------------------------------------
log "Configuring GDM autologin"
cat > /etc/gdm3/custom.conf <<EOF
[daemon]
WaylandEnable=true
AutomaticLoginEnable=true
AutomaticLogin=${LEARNER}
EOF

# --- 5. GNOME defaults: no screen blank or lock mid-lab ----------------------
log "Setting GNOME defaults"
install -d /etc/dconf/profile /etc/dconf/db/local.d
printf '%s\n' 'user-db:user' 'system-db:local' > /etc/dconf/profile/user
cat > /etc/dconf/db/local.d/00-lab <<'EOF'
[org/gnome/desktop/session]
idle-delay=uint32 0

[org/gnome/desktop/screensaver]
lock-enabled=false
idle-activation-enabled=false

[org/gnome/settings-daemon/plugins/power]
sleep-inactive-ac-type='nothing'

[org/gnome/desktop/interface]
enable-animations=false
EOF
dconf update

# --- 6. Boot into the graphical session -------------------------------------
log "Enabling graphical boot"
systemctl set-default graphical.target
systemctl enable gdm3
# spice-vdagentd (service and socket) has no [Install] section, so there is
# nothing to enable: it starts on demand when the VM's SPICE channel appears
# (udev rule from the package), and the per-user spice-vdagent is launched by
# the desktop session's autostart entry.

# --- 7. Clean up so the saved image is smaller ------------------------------
log "Cleaning up"
# /etc/resolv.conf must not keep the build session's DNS settings (a static
# "nameserver 10.96.0.1 / search build.internal" breaks name resolution in the
# lab). Point it at systemd-resolved's stub so each VM uses its own DNS.
ln -sf /run/systemd/resolve/stub-resolv.conf /etc/resolv.conf
apt-get clean
rm -rf /var/lib/apt/lists/*

# Do NOT run `sbx login` or store any tokens before saving the image.

log "Done. Start GDM (or reboot) and confirm in the Display panel that GNOME logs in as ${LEARNER}, then Publish."
echo "Reminder: don't run 'sbx login' or start any sandboxes in this session; that state would be published too."
