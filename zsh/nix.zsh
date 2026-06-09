# nix dotfiles helpers
# macOS: nix-darwin (darwin-rebuild). Linux: home-manager standalone.
# Override: DOTFILES_NIX_DIR, DOTFILES_NIX_HOST, DOTFILES_NIX_USER
emulate -L zsh

: "${DOTFILES_NIX_DIR:=$HOME/projects/dotfiles/nix}"
: "${DOTFILES_NIX_HOST:=my-mac}"
: "${DOTFILES_NIX_USER:=$(whoami)}"

unalias nix-switch nix-upgrade 2>/dev/null

nix-switch() {
  if [[ "$(uname)" == "Darwin" ]]; then
    command sudo darwin-rebuild switch --flake "${DOTFILES_NIX_DIR}#${DOTFILES_NIX_HOST}" "$@"
  else
    command home-manager switch --flake "${DOTFILES_NIX_DIR}#${DOTFILES_NIX_USER}@${DOTFILES_NIX_HOST}" "$@"
  fi
}

nix-upgrade() {
  (
    cd "$DOTFILES_NIX_DIR" || return 1
    command nix flake update
    nix-switch "$@"
  )
}

dotfiles-upgrade() {
  if [[ "$(uname)" == "Darwin" ]]; then
    echo "==> brew upgrade"
    brew upgrade && brew upgrade --cask --greedy
    echo ""
  fi
  echo "==> nix upgrade"
  nix-upgrade "$@"
}
