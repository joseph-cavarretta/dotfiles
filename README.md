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

The configs assume these tools are installed. Install them with your platform's package
manager.

### Both platforms

- Git uses `gh` as its credential helper, so `gh` must be on `PATH`.
- Neovim needs a Nerd Font, `ripgrep`, `fd`, and `make` for telescope, plus a clipboard
  provider (`wl-clipboard` or `xclip` on Linux; macOS has one built in). Mason installs
  the LSP servers.
- Vim loads its plugins as submodules. Run `git submodule update --init --recursive`
  after cloning.
- Glow reads its theme from `GLAMOUR_STYLE`, which `.zshenv` sets.
- The agent harness needs `jq` and `uv` (see the agent-dev-harness README).
- To restore the VSCode extensions, run
  `xargs -n1 code --install-extension < vscode/vscode-extensions.txt`.

### macOS

- The bluetooth helpers (`bt_on`, `bt_off`, and `bt_status`) need `brew install blueutil`.

### Arch desktop (Hyprland)

Hyprland 0.57 and later loads `hypr/.config/hypr/hyprland.lua`. The repo keeps
`hyprland.conf` only for machines still on 0.56 or older.

Install these with `pacman -S`, except the two marked AUR:

- Session services: `xdg-desktop-portal-hyprland`, `pipewire`, `wireplumber` (the
  volume keys call `wpctl`), `hyprpolkitagent` for admin password prompts, and `mako`
  for notifications. `hyprland.lua` starts the last two at login.
- Bar and tray: `waybar` and `network-manager-applet`.
- Apps opened by keybinds: `kitty`, `wofi`, `thunar`, `zed`, `obsidian`, and
  `google-chrome` (AUR). `Super+Z` also needs `jq`.
- Screenshots (`Print` or `Super+Shift+S`): `grim`, `slurp`, and `wl-clipboard`. They
  save to `~/Pictures/Screenshots/`, so create that folder first.
- Wallpaper: `mpvpaper` (AUR) plus a video wallpaper at `~/.wallpaper/…mp4`. The video
  is machine-local and not tracked here. The launcher is
  `hypr/.config/hypr/scripts/mpvpaper-loop.sh`.
- Lock screen (`Super+L`): `hyprlock` plus a still frame of the wallpaper at
  `~/.wallpaper/cherry-blossom-lock.png`, also machine-local. The `ffmpeg` command that
  makes the frame is in `hypr/.config/hypr/hyprlock.conf`.
