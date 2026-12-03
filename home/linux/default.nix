{
  config,
  lib,
  pkgs,
  server,
  ...
}:

{
  imports = [
    ./cursor.nix
    ./firefox.nix
  ];

  config = lib.mkIf (!server && pkgs.stdenv.hostPlatform.isLinux) {
    home.packages = [
      # desktop applications
      pkgs.gimp
      pkgs.pinta

      # utilities
      pkgs.alsa-utils
      pkgs.grim
      pkgs.slurp
      pkgs.wev
      pkgs.wl-clipboard
      pkgs.xdg-utils
    ];

    # fonts.fontconfig.enable = true;
    # xdg.configFile."fontconfig/fonts.conf".source = ./fonts.conf;
  };
}
