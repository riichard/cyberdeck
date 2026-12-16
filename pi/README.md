# Raspberry Pi configuration

Configuration recovered from the cyberdeck's SD card on 2026-12-14, after the
root filesystem got corrupted. Files are laid out by where they live on the Pi.

## System

- Raspberry Pi OS (64-bit, Bullseye), image `2022-09-22`, desktop + i3
- Hostname `cyberdeck`, user `richard`, autologin via LightDM
- Screen: 640x480 HDMI panel (EDID vendor `JZI`), mounted upside down
- UPS: Geekworm x728 v1.x on GPIO 5 (shutdown) / 12 (boot), 18650 cells
- i3 4.23 built from source (`~/Downloads/i3-4.23`) into `/usr/local/bin`

## Files

| Repo path | Pi path | What it does |
|---|---|---|
| `boot/config.txt` | `/boot/config.txt` | HDMI mode `hdmi_group=1 hdmi_mode=16`, overscan 32px left/right, I2C on (x728), KMS, 64-bit |
| `boot/cmdline.txt` | `/boot/cmdline.txt` | Kernel args. `PARTUUID` changes with a fresh flash: keep the new card's value |
| `home/dispsetup.sh` | `~/dispsetup.sh` | xrandr: 640x480, rotated `inverted`, panned/offset so the image fits the bezel. Started from i3 config (`exec --no-startup-id $HOME/dispsetup.sh`) |
| `home/.xsession` | `~/.xsession` | Starts `/usr/local/bin/i3` |
| `home/.config/monitors.xml` | `~/.config/monitors.xml` | Monitor layout (HDMI-1 640x480 upside down) |
| `etc/lightdm/lightdm.conf` | `/etc/lightdm/lightdm.conf` | Autologin `richard`; `display-setup-script=/usr/share/dispsetup.sh` |
| `etc/modules` | `/etc/modules` | Loads `i2c-dev` (needed for x728 battery readout) |
| `usr/share/ovscsetup.sh` | `/usr/share/ovscsetup.sh` | Zeroes HDMI margins, sourced by dispsetup |
| `usr/local/bin/x728-*.sh` | `/usr/local/bin/` | x728 power button / safe shutdown scripts |

`/usr/share/dispsetup.sh` (used by LightDM) was in the corrupted directory and
could not be read; it was most likely a copy of `home/dispsetup.sh`.

## Other parts of the setup

- Dotfiles (i3, fish, kitty, nvim, qutebrowser, zsh…): `github.com/riichard/dotfiles`, branch `cyberdeck`, symlinked into `~`
- zsh framework: prezto, cloned to `~/.zprezto`
- `~/dev/x728-script`: `github.com/geekworm-com/x728-script`

## Restore on a fresh card

1. Flash Raspberry Pi OS, create user `richard`.
2. Copy `boot/config.txt` over `/boot/config.txt` (Bookworm: `/boot/firmware/config.txt`). Do not copy `cmdline.txt`; only compare it.
3. Install the screen setup:
   ```sh
   cp home/dispsetup.sh ~/ && chmod +x ~/dispsetup.sh
   sudo cp home/dispsetup.sh /usr/share/dispsetup.sh
   sudo cp usr/share/ovscsetup.sh /usr/share/
   cp home/.xsession ~/ ; mkdir -p ~/.config && cp home/.config/monitors.xml ~/.config/
   sudo cp etc/lightdm/lightdm.conf /etc/lightdm/
   ```
4. Clone dotfiles (`cyberdeck` branch) and run its `install.sh`.
5. x728: `sudo cp usr/local/bin/x728-*.sh /usr/local/bin/` and **make
   `x728-pwr.sh` start at boot** (it was installed but never started, so a
   drained battery cut power hard and corrupted the card). For example, add
   `/usr/local/bin/x728-pwr.sh &` to `/etc/rc.local` before `exit 0`, or use a
   systemd service. Also set up a low-battery shutdown (battery voltage over I2C).
