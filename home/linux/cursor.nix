{
  config,
  pkgs,
  lib,
  server,
  ...
}:

{
  config = lib.mkIf (!server && pkgs.stdenv.hostPlatform.isLinux) {
    home.pointerCursor = {
      enable = true;

      package = pkgs.callPackage ./packages/mocu-xcursor.nix { };
      name = "Mocu-White-Right";
      size = 64;

      x11.enable = true;
      gtk.enable = true;
    };
  };
}
