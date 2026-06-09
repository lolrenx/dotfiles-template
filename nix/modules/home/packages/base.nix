{ pkgs, ... }: {
  home.packages = with pkgs; [
    # Add CLI tools here — these come from nixpkgs
    # git
    # ripgrep
    # fzf
    # starship
    # direnv
  ];
}
