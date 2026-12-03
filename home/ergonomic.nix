{
  config,

  # (configured via `specialArgs` or `_module.args`)
  ergonomic ? false,
  ergonomicRepoPath,
  ...
}:

{
  lib.skip = {
    ergonomify =
      repoPath: path:
      let
        # NOTE(skip): `\w` nor `\\w` seem to work in this regex
        matches = (builtins.match "/nix/store/[A-Za-z0-9_-]+/(.+)" path);
      in
      if matches == null then
        builtins.trace "ergonomify: using raw path: ${path}" path
      else
        # rebase against where we know our local clone of this repo is
        "${repoPath}/${builtins.head matches}";

    /**
      Attempt to create an out-of-store symlink that points back to the cloned
      checkout, for use with `home.file."<path>".source`. If `ergonomic` isn't
      enabled, then a usual symlink into the Nix store is created.

      # Examples
      ```nix
      home.file.".config/jj/config.toml".source = config.lib.skip.ergonomic ./jj.toml;
      ```
    */
    ergonomic =
      path:
      if ergonomic then
        config.lib.file.mkOutOfStoreSymlink (
          config.lib.skip.ergonomify ergonomicRepoPath (builtins.toString path)
        )
      else
        path;
  };
}
