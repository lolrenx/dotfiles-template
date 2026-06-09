{ ... }: {
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
    };

    taps = [
      # "homebrew/cask-fonts"
    ];

    brews = [
      # "your-formula"
    ];

    casks = [
      # "1password"
      # "iterm2"
    ];
  };
}
