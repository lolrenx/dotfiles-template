{ pkgs, ... }: {
  imports = [
    ./packages/base.nix
  ];

  home.username = "your-username";
  home.homeDirectory = if pkgs.stdenv.isDarwin
    then "/Users/your-username"
    else "/home/your-username";

  home.stateVersion = "24.11";

  # Symlink dotfiles into home
  home.file = {
    ".zshrc".source = ../../../zsh/zshrc;
    ".zsh-modules" = {
      source = ../../../zsh;
      recursive = true;
    };
    ".gitconfig".source = ../../../git/.gitconfig;
  };
}
