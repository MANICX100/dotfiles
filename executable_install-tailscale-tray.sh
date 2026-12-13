#!/usr/bin/env bash
# Run manually as your desktop user after applying the IceWM dotfiles on Fedora.
# Requires doas. Grants this user local Tailscale management and disables Tailscale SSH.
set -euo pipefail

if (( EUID == 0 )) || [[ ! -f /etc/fedora-release ]] || ! command -v doas >/dev/null; then
    echo 'Run as the desktop user on Fedora with doas configured.' >&2
    exit 1
fi

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
install_packages() {
    doas dnf install -y --setopt=install_weak_deps=False "$@"
}

if ! command -v tailscale >/dev/null || ! tailscale systray --help >/dev/null 2>&1; then
    if [[ ! -e /etc/yum.repos.d/tailscale.repo ]]; then
        curl -fsSL https://pkgs.tailscale.com/stable/fedora/tailscale.repo -o "$work/tailscale.repo"
        echo "87206259fb7032fb4147eabccf4ffdb0b4d850d0519ef4c6991cf8c4d100ac13  $work/tailscale.repo" | sha256sum -c -
        doas install -m644 "$work/tailscale.repo" /etc/yum.repos.d/tailscale.repo
    fi
    install_packages tailscale
    tailscale systray --help >/dev/null
fi

if ! command -v snixembed >/dev/null; then
    install_packages gcc make vala pkgconf-pkg-config gtk3-devel libdbusmenu-gtk3-devel
    rev=6339bafee3c766be3525f20f9766b04e5860536f
    curl -fsSL "https://git.sr.ht/~steef/snixembed/archive/$rev.tar.gz" -o "$work/source.tar.gz"
    echo "2121d09f2000d3577de4167a2d6702bde71688b8f255b7e0c536ca0e34b7bab1  $work/source.tar.gz" | sha256sum -c -
    tar -xzf "$work/source.tar.gz" -C "$work"
    make -C "$work/snixembed-$rev"
    doas install -Dm755 "$work/snixembed-$rev/snixembed" /usr/local/bin/snixembed
fi

doas systemctl enable --now tailscaled.service
doas tailscale set --operator="$(id -un)" --ssh=false
echo 'Ready. On a new device, run tailscale up to sign in locally.'
echo 'The chezmoi IceWM startup file starts the tray at your next login.'
