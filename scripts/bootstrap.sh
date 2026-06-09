#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-$HOME/projects/dotfiles}"
HOST="${1:-}"

# ── Xcode CLI tools (macOS) ────────────────────────────────────────────────
if [[ "$(uname)" == "Darwin" ]] && ! xcode-select -p &>/dev/null; then
  echo "==> Installing Xcode CLI tools..."
  xcode-select --install
  echo "Re-run this script after Xcode tools finish installing."
  exit 0
fi

# ── Nix ───────────────────────────────────────────────────────────────────
if ! command -v nix &>/dev/null; then
  echo "==> Installing Lix (nix)..."
  curl -sSf -L https://install.lix.systems/lix | sh -s -- install
  # Re-source nix profile so nix is available immediately
  # shellcheck disable=SC1091
  [[ -f /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]] && \
    source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi

# ── macOS: nix-darwin ─────────────────────────────────────────────────────
if [[ "$(uname)" == "Darwin" ]]; then
  if [[ -z "$HOST" ]]; then
    echo "Available hosts:"
    ls "$DOTFILES_DIR/nix/hosts/"
    read -rp "Host alias: " HOST
  fi
  echo "==> Applying nix-darwin config for $HOST..."
  sudo darwin-rebuild switch --flake "$DOTFILES_DIR/nix#$HOST"

# ── Linux: home-manager standalone ────────────────────────────────────────
else
  if ! command -v home-manager &>/dev/null; then
    echo "==> Installing home-manager..."
    nix run home-manager/master -- init --switch
  fi
  if [[ -z "$HOST" ]]; then
    echo "Available hosts:"
    ls "$DOTFILES_DIR/nix/hosts/"
    read -rp "Host alias: " HOST
  fi
  USER="$(whoami)"
  echo "==> Applying home-manager config for $USER@$HOST..."
  home-manager switch --flake "$DOTFILES_DIR/nix#$USER@$HOST"
fi

echo ""
echo "Done. Open a new shell or source ~/.zshrc."
