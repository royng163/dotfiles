# dotfiles

Portable settings for macOS, WSL Ubuntu and Windows, managed with [chezmoi](https://www.chezmoi.io/).

## Setup

Install chezmoi with Homebrew (macOS), Snap (WSL), or winget (Windows), then:

```sh
chezmoi init royng163
# Add machine-local [data] values to ~/.config/chezmoi/chezmoi.toml.
chezmoi diff
chezmoi apply -v
```

Run Windows applies in a real terminal because nvm-windows requires a console.
Install Orca, then sign into Codex and review plugin trust prompts locally.

## What syncs

| Settings | macOS | WSL | Windows |
| --- | :---: | :---: | :---: |
| zsh, bat | Yes | Yes | |
| Starship | Yes | Yes | Yes |
| Codex instructions and Git rules | Yes | Yes | |
| Shared agent instructions, skills and MCP | Yes | Yes | |
| Orca profiles and team prompts | Yes | Yes | |
| Windows Terminal theme/settings, PowerShell profile | | | Yes |

Six custom skills are synced: audit, browser-check, changelog, commit-msg,
mr-description and work-note, including its helper. Archify v3.2.0 is installed
from a pinned, checksum-verified release only when missing; existing builds stay in place.
Context7 and Patchright share one registry in `home/.chezmoitemplates/mcp-servers.json`.
It renders to `~/.agents/mcp.json`; other clients need adapters. Sessions, authentication and
imported memories remain local.

## Orca teams

Orca's bundled orchestration skill is installed when its CLI is available, preserving customized
copies. Install it after Orca:

```sh
orca skills install --skill orchestration --agent universal --json
```

On Linux, use `orca-ide` instead of `orca`. Say **“Orca this”** or **“Use Orca teams”** to request
supervised Codex workers. Orca profiles live in `dot_codex`; Orca UI settings and keybindings stay
local.

## Installed tools

macOS/WSL scripts provision nvm + Node LTS, Miniforge, shell tools and plugins,
Starship, gitleaks, MCP dependencies, Chromium and shared skills.
macOS also gets Cascadia Mono NF. Linux sets zsh as the login shell.
Windows scripts install terminal/developer tools and the font, configure Node LTS,
and apply Explorer, taskbar, privacy and development preferences with UAC as needed.
Shell profiles stay chezmoi-managed; installers skip tools already present.

## Maintenance

Sources live under `home/` (`.chezmoiroot`); OS selection is in `.chezmoiignore`.
Edit shared templates for portable preferences, then review and apply:

```sh
chezmoi diff
chezmoi apply
chezmoi status    # empty when managed files match
chezmoi managed  # targets for this machine
```

The local chezmoi Git automation policy may commit/push during operations; review it
before changing sources. The repository's pre-commit hook runs gitleaks on staged files.

[MIT license](LICENSE)
