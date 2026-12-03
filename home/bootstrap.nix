{
  system,
  inputs,
  username ? "skip",
  homeDirectory ? (
    # TODO(skip): use `pkgs.stdenv.hostPlatform.isLinux` somehow?
    if system == "aarch64-linux" || system == "x86_64-linux" then
      "/home/${username}"
    else
      "/Users/${username}"
  ),
  specialArgs ? { },
  server ? "infer",
}:

let
  inherit (inputs) home-manager nixpkgs;

  # see: https://zimbatm.com/notes/1000-instances-of-nixpkgs
  # do we _need_ to do this? maybe as long as we only do it once (here), it's ok.
  pkgs = import nixpkgs {
    config.allowUnfree = true;
    inherit system;
  };

  inherit (pkgs) lib;

  serverResolved = if server == "infer" then pkgs.stdenv.hostPlatform.isLinux else server;

  baseModule = { ... }: {
    home.username = username;
    home.homeDirectory = homeDirectory;
  };
in
home-manager.lib.homeManagerConfiguration {
  inherit pkgs;

  modules = [
    ./home.nix
    baseModule
  ];

  extraSpecialArgs =
    let
      workstationArgs = {
        # creates out-of-store symlinks for some configs so you don't
        # constantly incur the overhead of a nix build
        ergonomic = true;
        ergonomicRepoPath = "${homeDirectory}/src/prj/nixfiles";
      };
    in
    {
      # always forward flake inputs
      inherit inputs;
      server = serverResolved;
    }
    // (lib.optionalAttrs (!serverResolved) workstationArgs)
    // specialArgs;
}
