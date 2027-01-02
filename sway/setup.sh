#!/usr/bin/env bash
# To be run after `dotter deploy`.
set -euo pipefail

packages=(
    # Build tools
    base-devel clang git unzip

    # Sway desktop
    sway-contrib swaylock swayidle xorg-xwayland fuzzel mako satty
    xdg-utils xdg-desktop-portal-wlr

    # Audio, media, brightness
    pipewire-alsa pipewire-jack pipewire-pulse
    wireplumber playerctl brightnessctl

    # Power modes
    power-profiles-daemon

    # Apps
    firefox kitty yazi librsvg impala iwd
    neovim tree-sitter-cli ripgrep fd
    poppler 7zip imagemagick

    # Shell
    eza fastfetch fzf just starship tmux zoxide

    # Removable drives, SSH
    udiskie openssh

    # Fonts
    ttf-iosevkaterm-nerd noto-fonts noto-fonts-cjk noto-fonts-emoji
)

units=(
    ssh-agent.socket
    udiskie.service
)

if [[ ! -e ~/.config/systemd/user/udiskie.service ]]; then
    echo "Run 'dotter deploy' first" >&2
    exit 1
fi

sudo pacman -Syu --needed "${packages[@]}"

sudo systemctl enable iwd.service systemd-networkd.service systemd-resolved.service --now
sudo systemctl enable power-profiles-daemon.service --now

systemctl --user daemon-reload
systemctl --user enable --now "${units[@]}"

cat <<'EOF'

TODO:
  - Wi-Fi: disable NetworkManager if it is enabled
  - DHCP: set DHCP=yes under [Network] in the wlan and ethernet .network files
    in /etc/systemd/network (create them if missing), then restart systemd-networkd
  - DNS: if /etc/resolv.conf isn't a symlink to stub-resolv.conf, run:
    sudo ln -sf ../run/systemd/resolve/stub-resolv.conf /etc/resolv.conf
  - AUR: xdg-desktop-portal-termfilechooser-hunkyburrito-git, wayfreeze
  - Built from source: wzoom
  - ~/.ssh/config: add "AddKeysToAgent yes" to load keys into the agent on first use
EOF
