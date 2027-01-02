# Cisco
Note:
Needs cisco-secure-client and webkit2gtk-4.1 (the login window does not support webkitgtk-6.0).
The entry disables WebKitGTK's DMABUF renderer, which breaks the login window on NVIDIA + Wayland.

# Other
Note:
Packages to install for sway setup, setup script?

# Setup improvements
- [ ] Set up the iwd configuration automatically in `sway/setup.sh`
- [ ] Mention the packages to install by hand before the repo can be cloned and `sway/setup.sh` run
      (also in the README, since the script can't be read before cloning):
  - `sudo`, installed as root before setting up the main user (see below)
  - `git`, to clone the repo
  - `openssh`, to generate the SSH key
  - `sway` and `firefox`, to add the SSH key to GitHub from the laptop
    (or only `github-cli`: `gh auth login` works from a terminal)
  - `xdg-utils`, only so `gh auth login` can open the browser by itself
    (otherwise open https://github.com/login/device on any device and enter the code)
  - `wl-clipboard`, to copy the SSH key from the terminal: `wl-copy < ~/.ssh/id_ed25519.pub`
  - `foot`, the terminal in sway's default config (`Super+Enter`), needed until the dotfiles are deployed
  - `base-devel` and `rustup`, to build dotter. Run `rustup default stable` before `cargo install dotter`,
    rustup doesn't install a toolchain by itself
- [ ] Fix the swaylock text, it's too big and clips out of the circle: lower `font-size` (48) or raise
      `indicator-radius` (100) in `sway/swaylock/config`
- [ ] Document creating the main user in the README (run as root on a fresh install):
  - Create the user in the wheel group: `useradd -m -G wheel -s /bin/bash <user>`, then `passwd <user>`
    (existing user: `usermod -aG wheel <user>`)
  - Give the wheel group all rights: run `EDITOR=nvim visudo` and uncomment `%wheel ALL=(ALL:ALL) ALL`
  - Log in as that user and check with `sudo whoami`, it should print `root`

# Laptop setup

## Install
- [x] `sudo pacman -Syu --needed git base-devel rustup`, `rustup default stable`, `cargo install dotter`
- [x] Clone the repo to `~/dotfiles`
- [x] Copy `.dotter/local.linux-sway.toml` to `.dotter/local.toml`
- [x] `dotter deploy --dry-run`, then `dotter deploy` (`--force` replaces existing files such as `~/.bashrc`)
- [x] Run `sway/setup.sh` (starts iwd, so Wi-Fi through NetworkManager may drop)
- [x] Add cisco VPN, test it

## Network
- [x] Disable NetworkManager if enabled: `sudo systemctl disable --now NetworkManager`
- [x] Set `DHCP=yes` under `[Network]` in the wlan and ethernet files in `/etc/systemd/network`, then restart systemd-networkd
- [x] If `/etc/resolv.conf` isn't a symlink to `stub-resolv.conf`: `sudo ln -sf ../run/systemd/resolve/stub-resolv.conf /etc/resolv.conf`
- [x] Setup ethernet, test ethernet.
- [ ] Set up eduroam (see below), while there is another way to get online

### eduroam
- [ ] Get the settings from the school's IT page, or download the Linux installer from https://cat.eduroam.org.
      Don't run it (made for NetworkManager/wpa_supplicant), read the settings from it in a text editor:
      EAP method, inner method, anonymous identity, server name, CA certificate
- [ ] Create the config with `sudoedit /var/lib/iwd/eduroam.8021x`:

```ini
[Security]
EAP-Method=PEAP
EAP-Identity=anonymous@school.edu
EAP-PEAP-CACert=embed:school_ca
EAP-PEAP-ServerDomainMask=radius.school.edu
EAP-PEAP-Phase2-Method=MSCHAPV2
EAP-PEAP-Phase2-Identity=you@school.edu
EAP-PEAP-Phase2-Password=your-password

[Settings]
AutoConnect=true

[@pem@school_ca]
-----BEGIN CERTIFICATE-----
...
-----END CERTIFICATE-----
```

- [ ] `sudo chmod 600 /var/lib/iwd/eduroam.8021x`
- [ ] Connect with `impala`. If it fails: `journalctl -u iwd -e`

Notes:
- For TTLS with PAP: `EAP-Method=TTLS`, replace `PEAP` with `TTLS` in the other names, and use
  `EAP-TTLS-Phase2-Method=Tunneled-PAP`. All options: `man iwd.network`
- Always set the CA certificate and server name, otherwise a fake eduroam hotspot could capture the login
- Never commit this file, it contains the password in plain text
- Embed the certificate or store it outside of `/home`, iwd can't read files there

## Security
- [x] Set up ufw: install it, `sudo ufw default deny incoming`, `sudo ufw default allow outgoing`, `sudo ufw enable`, `sudo systemctl enable --now ufw`
- [x] Add `AddKeysToAgent yes` to `~/.ssh/config`

## Apps
- [x] AUR: `wayfreeze` (screenshot keybinds), `xdg-desktop-portal-termfilechooser-hunkyburrito-git` (yazi file picker)
- [x] Build `wzoom` from source
- [x] Install the nvim tools through Mason: clangd, basedpyright, lua-language-server, clang-format, stylua, codelldb
- [ ] nvim add some code to automatically build `telescope-fzf-native`

## Intel
- [x] Install `intel-media-driver` and `libva-utils`, check that `vainfo` lists H264 and VP9
- [x] Check hardware video decoding in Firefox (`about:support`, Media section)
- [x] Make sure `intel-ucode` is installed
- [x] Install `sof-firmware` if the speakers or mic don't work
- [x] Install `vulkan-intel` if needed for games or other Vulkan apps
- [x] Have to enable these services: `systemctl --user start pipewire.socket pipewire-pulse.socket wireplumber.service`

## Hardware
- [x] Add `output eDP-1 scale <value>` to `sway/sway/output.conf`, then check font sizes
- [x] Touchpad: tapping, scrolling
- [x] Brightness keys and popup
- [x] `$mod+F10`, and battery level updates in the bar
- [x] Switch to power saver at 20%, and back when plugged in
- [x] Lock on lid close
- [x] Idle times (`sway/sway/scripts/idle.sh`): lock, screen off, suspend on battery

## Unordered
- [x] Add whether battery is charging in sway bar
- [x] Shorten param/thing name in swaybar (battery -> BAT or smth)
