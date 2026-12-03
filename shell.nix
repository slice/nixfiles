# permits access to dependencies pinned via lon
{ ... }:

let
  sources = import ./lon.nix;
  nixpkgs = sources.nixos-unstable;
  pkgs = import nixpkgs {
    config.allowUnfree = true;
  };

  home-manager = import sources.home-manager { inherit pkgs; };
in
builtins.trace "nixpkgs: ${nixpkgs}" pkgs.mkShellNoCC {
  packages = [
    # https://github.com/nix-community/home-manager/blob/782454e2b534532bf0dfbd23227cd9c98a7a7f28/default.nix#L40
    home-manager.home-manager
  ];
}
