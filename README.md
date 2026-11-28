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

# fresh machine: install every package, then symlink everything
make bootstrap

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

`make bootstrap` installs every package the configs need, then runs `make all`. The
package lists live in [`packages/`](packages/):

- [`arch.txt`](packages/arch.txt): official Arch repos, installed with `pacman`
- [`aur.txt`](packages/aur.txt): AUR, installed with `yay`
- [`Brewfile`](packages/Brewfile): macOS, installed with `brew bundle`

To add a dependency, add it to the matching list.

### Before you run it

- Arch: `sudo pacman -S --needed git base-devel`, so you can clone the repo and run `make`
- macOS: install Homebrew, which also installs the Xcode command line tools
- Add an SSH key to GitHub: `make all` clones agent-dev-harness over SSH
- After it finishes, run `gh auth login`: git uses `gh` as its credential helper

### What it doesn't cover

#### VSCode extensions

- Install them yourself with
  `xargs -n1 code --install-extension < vscode/vscode-extensions.txt`
- The Arch `code` package installs from Open VSX, which doesn't carry Microsoft-only
  extensions such as Pylance and Copilot

#### Neovim language servers

- Mason installs them from inside Neovim

#### Wallpaper and lock screen

These files stay on each machine and aren't tracked in git:

- The wallpaper video. `hypr/.config/hypr/scripts/mpvpaper-loop.sh` expects it at
  `~/.wallpaper/cherry-blossom-ghost-of-tsushima-moewalls-com.mp4`
- The lock-screen frame, `~/.wallpaper/cherry-blossom-lock.png`. The `ffmpeg` command
  that makes it is in `hypr/.config/hypr/hyprlock.conf`

#### Hyprland version

- Hyprland 0.57 and later loads `hyprland.lua`. The repo keeps `hyprland.conf` only for
  machines on 0.56 or older
