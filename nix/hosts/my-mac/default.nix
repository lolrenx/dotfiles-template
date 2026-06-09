{ ... }: {
  imports = [
    ../../modules/darwin
  ];

  # Replace with your macOS username
  system.primaryUser = "your-username";

  users.users."your-username" = {
    name = "your-username";
    home = "/Users/your-username";
  };
}
