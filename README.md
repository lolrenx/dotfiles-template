# dotfiles

Personal macOS/Linux configuration template. App configs live in their own top-level dirs (`zsh/`, etc.). Package management lives in `nix/`.

```
dotfiles/
├── nix/
│   ├── flake.nix
│   ├── hosts/my-mac/          # macOS host (nix-darwin)
│   ├── modules/darwin/        # macOS system settings, homebrew
│   └── modules/home/          # user packages + dotfile wiring (shared)
└── zsh/
    ├── zshrc                  # source this from ~/.zshrc
    ├── nix.zsh                # nix helpers (nix-switch, nix-upgrade)
    └── aliases.zsh            # your aliases and functions
```

## Setup

1. Fork and clone this repo to `~/projects/dotfiles`
2. Replace `your-username` everywhere: `flake.nix`, `nix/hosts/my-mac/default.nix`, `nix/modules/home/default.nix`, `git/.gitconfig`
3. Rename `nix/hosts/my-mac/` to your machine hostname
4. Run bootstrap:

```bash
bash ~/projects/dotfiles/scripts/bootstrap.sh
```

Bootstrap installs [Lix](https://lix.systems) (nix) if missing, then applies the config. Pass a host alias to skip the prompt:

```bash
bash ~/projects/dotfiles/scripts/bootstrap.sh my-mac
```

## Day-to-day

| Command | Action |
|---------|--------|
| `nix-switch` | Apply config changes |
| `nix-upgrade` | Update flake pins + apply |
| `dotfiles-upgrade` | `brew upgrade` (macOS) + `nix-upgrade` |

Override defaults with env vars:
```bash
export DOTFILES_NIX_DIR=~/projects/dotfiles/nix
export DOTFILES_NIX_HOST=my-mac       # your hostname
export DOTFILES_NIX_USER=your-username
```

## What's managed

| Layer | Tool | Scope |
|---|---|---|
| macOS system settings | nix-darwin `modules/darwin/` | dock, finder, homebrew |
| User packages | home-manager `modules/home/packages/` | CLI tools from nixpkgs |
| Dotfiles | home-manager `home.file` | zsh config symlinks |

## Customising

1. Aliases → `zsh/aliases.zsh`
2. CLI tools → `nix/modules/home/packages/base.nix`
3. macOS brew casks → `nix/modules/darwin/homebrew/base.nix`
4. macOS system defaults → `nix/modules/darwin/default.nix`
