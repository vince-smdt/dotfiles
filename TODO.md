# Cisco
Note:
Needs cisco-secure-client and webkit2gtk-4.1 (the login window does not support webkitgtk-6.0).
The entry disables WebKitGTK's DMABUF renderer, which breaks the login window on NVIDIA + Wayland.

# Other
Note:
Packages to install for sway setup, setup script?

# Laptop setup

## Install
- [ ] `sudo pacman -Syu --needed git base-devel rustup`, `rustup default stable`, `cargo install dotter`
- [ ] Clone the repo to `~/dotfiles`
- [ ] Copy `.dotter/local.linux-sway.toml` to `.dotter/local.toml` (add `"cisco"` if the VPN is needed)
- [ ] `dotter deploy --dry-run`, then `dotter deploy` (`--force` replaces existing files such as `~/.bashrc`)
- [ ] Run `sway/setup.sh` (starts iwd, so Wi-Fi through NetworkManager may drop)

## Network
- [ ] Disable NetworkManager if enabled: `sudo systemctl disable --now NetworkManager`
- [ ] Set `DHCP=yes` under `[Network]` in the wlan and ethernet files in `/etc/systemd/network`, then restart systemd-networkd
- [ ] If `/etc/resolv.conf` isn't a symlink to `stub-resolv.conf`: `sudo ln -sf ../run/systemd/resolve/stub-resolv.conf /etc/resolv.conf`
- [ ] Set up eduroam in `/var/lib/iwd/eduroam.8021x`, while there is another way to get online

## Security
- [ ] Set up ufw: install it, `sudo ufw default deny incoming`, `sudo ufw default allow outgoing`, `sudo ufw enable`, `sudo systemctl enable --now ufw`
- [ ] Add `AddKeysToAgent yes` to `~/.ssh/config`

## Apps
- [ ] AUR: `wayfreeze` (screenshot keybinds), `xdg-desktop-portal-termfilechooser-hunkyburrito-git` (yazi file picker)
- [ ] Build `wzoom` from source
- [ ] Install the nvim tools through Mason: clangd, basedpyright, lua-language-server, clang-format, stylua, codelldb

## Intel
- [ ] Install `intel-media-driver` and `libva-utils`, check that `vainfo` lists H264 and VP9
- [ ] Check hardware video decoding in Firefox (`about:support`, Media section)
- [ ] Make sure `intel-ucode` is installed
- [ ] Install `sof-firmware` if the speakers or mic don't work
- [ ] Install `vulkan-intel` if needed for games or other Vulkan apps

## Hardware
- [ ] Add `output eDP-1 scale <value>` to `sway/sway/output.conf`, then check font sizes
- [ ] Touchpad: tapping, scrolling, ignoring the palm while typing
- [ ] Brightness keys and popup
- [ ] `$mod+F10`, and battery level updates in the bar
- [ ] Switch to power saver at 20%, and back when plugged in
- [ ] Lock on lid close
- [ ] Idle times (`sway/sway/scripts/idle.sh`): lock, screen off, suspend on battery
