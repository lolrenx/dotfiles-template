{ ... }: {
  system.defaults = {

    dock = {
      autohide = true;
      # autohide-delay = 0.0;
      # autohide-time-modifier = 0.2;
      show-recents = false;
      # tilesize = 48;
      # orientation = "bottom"; # bottom, left, right
    };

    finder = {
      AppleShowAllExtensions = true;
      FXEnableExtensionChangeWarning = false;
      FXPreferredViewStyle = "Nlsv"; # list view; "icnv" icon, "clmv" column, "Flwv" gallery
      ShowPathbar = true;
      ShowStatusBar = true;
      # FXDefaultSearchScope = "SCcf"; # search current folder by default
    };

    trackpad = {
      Clicking = true; # tap to click
      # TrackpadThreeFingerDrag = true;
    };

    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      AppleShowAllExtensions = true;
      # KeyRepeat = 2;
      # InitialKeyRepeat = 15;
      # NSAutomaticSpellingCorrectionEnabled = false;
      # NSAutomaticCapitalizationEnabled = false;
    };

    screencapture = {
      location = "~/screenshots";
      type = "png";
    };

    # loginwindow.GuestEnabled = false;
  };
}
