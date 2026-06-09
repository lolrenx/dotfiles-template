{ ... }: {
  imports = [
    ./homebrew/base.nix
    ./system-defaults.nix
  ];

  security.pam.services.sudo_local.touchIdAuth = true;

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    trusted-users = [ "@admin" ];
  };

  nix.gc = {
    automatic = true;
    interval = { Weekday = 0; Hour = 3; Minute = 0; };
    options = "--delete-older-than 30d";
  };

  system.stateVersion = 5;
}
