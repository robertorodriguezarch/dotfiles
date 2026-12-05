# Dotfiles

Personal Arch Linux configuration files managed with Git, GNU Stow, and symbolic links.

My environment emphasizes minimalism, responsiveness, keyboard-driven navigation, and reproducibility.

## Environment

| Component | Application |
|---|---|
| Distribution | Arch Linux |
| Compositor | Hyprland |
| Terminal | Kitty |
| Shell | Bash |
| Shell enhancement | ble.sh |
| Editor | Neovim / LazyVim |
| Prompt | Starship (optional) |
| Status bar | Waybar |
| Application launcher | Wofi |
| Browser | Firefox |
| Wallpaper manager | Hyprpaper |
| Monitor management | Kanshi |
| Input remapping | keyd |
| Audio | PipeWire / WirePlumber |

## Repository Structure

```text
dotfiles/
├── bash/
├── firefox/
├── hypr/
├── kanshi/
├── keyd/
├── kitty/
├── nvim/
├── scripts/
├── starship/
├── systemd/
├── udev/
├── waybar/
├── wofi/
├── .gitignore
└── README.md
```

## Configuration Management

This repository uses three configuration management methods:

- **GNU Stow:** Home-directory configurations with predictable paths.
- **Manual symbolic links:** Firefox configurations with dynamically generated profile paths.
- **Root-owned copies:** Privileged system configurations for keyd, udev, and systemd.

System-level configurations are intentionally not symlinked into a user-writable repository.

## Installation

### Prerequisites

An existing Arch Linux installation with the relevant applications installed.

Core dependencies include:

- Git and GNU Stow
- Bash and bash-completion
- Hyprland with Lua configuration support
- Hyprpaper, Hyprshot, Kanshi, Waybar, Wofi and SwayNC
- Kitty, Neovim, Firefox and Yazi
- ble.sh and keyd
- jq, brightnessctl and playerctl
- PipeWire, WirePlumber and PulseAudio-compatible utilities
- pacman-contrib

Additional dependencies may be required by individual Neovim plugins.

### Clone

```bash
git clone https://github.com/robertorodriguezarch/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Back up existing configuration files before deployment.

Preview symbolic link creation:

```bash
stow -nv -t ~ bash hypr kanshi kitty nvim scripts starship waybar wofi
```

Deploy:

```bash
stow -v -t ~ bash hypr kanshi kitty nvim scripts starship waybar wofi
```

Review hardware-specific settings before starting Hyprland.

## System-Level Configuration

### keyd

Review device identifiers and back up existing configurations before installation.

```bash
sudo install -Dm644 keyd/etc/keyd/*.conf -t /etc/keyd/
sudo systemctl enable --now keyd
sudo keyd reload
```

Device identifiers can be inspected using:

```bash
sudo keyd monitor
```

### udev

The custom hardware database entry disables the ThinkPad F8 wireless toggle to prevent accidental network disconnections.

```bash
sudo install -Dm644 \
  udev/etc/udev/hwdb.d/99-thinkpad-keyboard.hwdb \
  /etc/udev/hwdb.d/99-thinkpad-keyboard.hwdb

sudo systemd-hwdb update
```

Reboot to ensure the updated hardware mapping is applied.

### systemd

Automated weekly pacman cache maintenance uses two complementary timers:

- `paccache.timer`: Retains the three most recent cached package versions by default.
- `clean-pacman-cache.timer`: Removes cached packages that are no longer installed.

Install the custom cleanup script and units:

```bash
sudo install -Dm755 \
  systemd/usr/local/bin/clean-pacman-cache.sh \
  /usr/local/bin/clean-pacman-cache.sh

sudo install -Dm644 \
  systemd/etc/systemd/system/clean-pacman-cache.service \
  systemd/etc/systemd/system/clean-pacman-cache.timer \
  -t /etc/systemd/system/

sudo systemctl daemon-reload
sudo systemctl enable --now paccache.timer clean-pacman-cache.timer
```

Requires `pacman-contrib`.

## Firefox

The custom `userContent.css` hides the TypeRacer racetrack while preserving the text and typing interface.

Locate the active Firefox profile through `about:profiles`.

Create its `chrome` directory if necessary, back up any existing stylesheet, and link the repository stylesheet into that directory:

```bash
ln -s "$HOME/dotfiles/firefox/chrome/userContent.css" \
  /path/to/firefox/profile/chrome/userContent.css
```

Enable the following preference in `about:config`:

```text
toolkit.legacyUserProfileCustomizations.stylesheets = true
```

Restart Firefox.

## Customizations

### Logitech G502 HERO

Mouse movement and scrolling are configured through Hyprland, while keyboard-style mouse shortcuts are remapped through keyd.

| Setting | Configuration |
|---|---|
| Custom acceleration multiplier | 1.35 |
| Scroll factor | 1.5 |
| Scroll wheel tilt left | Ctrl + Shift + Tab |
| Scroll wheel tilt right | Ctrl + Tab |
| G-Shift | Non-repeating Ctrl + W |

The non-repeating close-tab macro prevents multiple tabs from closing when the mouse button is held.

### ThinkPad

- Automatic touchpad disabling when the external mouse is connected.
- Automatic touchpad re-enabling when the mouse is disconnected.
- Lid-switch display management.
- Disabled F8 wireless toggle.
- Device-specific keyboard remappings.

The automatic touchpad management script requires Bash, jq, and hyprctl.

### Shell

- Minimalist single-line Bash prompt.
- Syntax highlighting and autosuggestions through ble.sh.
- Bash completion.
- Optional Starship prompt configuration.
- Automatic Hyprland startup from TTY1.

### Keyboard

- Device-specific remappings for external and internal keyboards.
- Keyboard repeat rate of 40 repetitions per second.
- Keyboard repeat delay of 250 milliseconds.

## Updating Configurations

Stow-managed files are linked directly to this repository. Editing a linked configuration automatically modifies the corresponding Git-tracked file.

```bash
cd ~/dotfiles
git status
git diff
git add <file>
git commit -m "Describe changes"
git push
```

Existing symbolic links do not need to be recreated after editing their target files.

System-level configurations must be synchronized manually between the repository and their installed locations.

## Portability

This repository is tailored to my personal hardware and workflow.

Review the following before deploying on another machine:

- Monitor identifiers and resolutions.
- Keyboard and mouse device identifiers.
- ThinkPad-specific hardware mappings.
- Touchpad identifiers.
- Firefox profile paths.
- Application dependencies and optional development tools.

The repository is intended to reproduce my working environment, not replace a complete operating system installation or backup.
