# Dotfiles

Personal configuration files, managed as [GNU Stow](https://www.gnu.org/software/stow/) packages and symlinked into `$HOME`. Cross-platform: macOS and Arch Linux.

## Screenshots

Hyprland with Waybar on Arch Linux.

![Desktop](assets/hyprland-desktop.png)
![Editor split](assets/hyprland-editor-split.png)
![Terminal and editor](assets/hyprland-terminal-editor.png)
![Obsidian graph](assets/hyprland-obsidian-graph.png)

## What's included

| Package | Configures | Platform |
|---|---|---|
| `zsh` | Shell config, aliases, and functions | both |
| `vim` | Vim with onedark theme; plugins as native `pack/` submodules | both |
| `nvim` | Neovim (lazy.nvim), modular `lua/` config | both |
| `tmux` | Terminal multiplexer | both |
| `kitty` | Terminal emulator | both |
| `git` | Git config | both |
| `glow` | Markdown viewer theme | both |
| `vscode` | Editor settings and extensions list | both |
| `zed` | Editor settings | both |
| `hypr` | Hyprland window manager | Linux |
| `waybar` | Status bar | Linux |
| `conky` | Desktop system monitor | Linux |

## Usage

Requires GNU Stow (`sudo pacman -S stow` / `brew install stow`).

```bash
git clone --recurse-submodules https://github.com/joseph-cavarretta/dotfiles.git
cd dotfiles

# symlink everything for this OS (detected via uname)
make all

# or a single package
make zsh
```

`make all` is OS-aware: it stows the common packages plus `glow`/`vscode` (with the correct
per-OS paths) on both platforms, and additionally installs `hypr`/`waybar`/`conky` on Linux.
Each target runs `stow -t $HOME -R <package>`, so re-running is idempotent.

## AI agent setup

Claude Code instructions, permissions, guardrail hooks, the Python style guide, the vault scaffold,
and the delegation MCP server live in [agent-dev-harness](https://github.com/joseph-cavarretta/agent-dev-harness).
`make all` runs `make harness`, which clones it into `~/dev/agent-dev-harness` and runs its installer.

## Runtime dependencies

The configs assume these tools are installed.

### Both platforms

#### Git

- `gh` on `PATH`, used as the credential helper

#### Neovim

- A Nerd Font
- `ripgrep`, `fd`, and `make` for telescope
- `wl-clipboard` or `xclip` on Linux (macOS has a clipboard built in)
- LSP servers install through Mason

#### Vim

- Run `git submodule update --init --recursive` after cloning

#### Glow

- `GLAMOUR_STYLE` sets the theme (defined in `.zshenv`)

#### Agent harness

- `jq` and `uv` (see the agent-dev-harness README)

#### VSCode extensions

- Restore with `xargs -n1 code --install-extension < vscode/vscode-extensions.txt`

### macOS

#### Bluetooth helpers

- `blueutil` (`brew install blueutil`) for `bt_on`, `bt_off`, and `bt_status`

### Arch desktop (Hyprland)

Hyprland 0.57 and later loads `hypr/.config/hypr/hyprland.lua`. The repo keeps
`hyprland.conf` only for machines on 0.56 or older. Install everything below with
`pacman -S` unless it says AUR.

#### Session services

- `xdg-desktop-portal-hyprland`
- `pipewire` and `wireplumber` (the volume keys call `wpctl`)
- `hyprpolkitagent` for admin password prompts, started at login
- `mako` for notifications, started at login

#### Bar and tray

- `waybar`
- `network-manager-applet`

#### Keybind apps

- `kitty`, `wofi`, `thunar`, and `obsidian`
- `zed`, plus `jq` for `Super+Z`
- `google-chrome` (AUR) for `Super+G`, `Super+C`, `Super+Y`, and `Super+I`

#### Screenshots

- `grim`, `slurp`, and `wl-clipboard`
- The folder `~/Pictures/Screenshots/` must exist

#### Wallpaper

- `mpvpaper` (AUR)
- A video at `~/.wallpaper/…mp4`, kept on the machine and not tracked here
- Launcher: `hypr/.config/hypr/scripts/mpvpaper-loop.sh`

#### Lock screen

- `hyprlock`, opened with `Super+L`
- A still frame at `~/.wallpaper/cherry-blossom-lock.png`, kept on the machine
- The `ffmpeg` command that makes the frame is in `hypr/.config/hypr/hyprlock.conf`
