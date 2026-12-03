{
  pkgs,
  config,
  lib,
  ...
}:

let
  nvim = pkgs.neovim-unwrapped;
  lua = code: ''
    lua <<EOF
    ${code}
    EOF
  '';
in
{
  programs.neovim = {
    enable = true;
    package = nvim;
    extraConfig = lua ''
      vim.g.sqlite_clib_path = "${pkgs.sqlite.out}/lib/libsqlite3${pkgs.stdenv.hostPlatform.extensions.sharedLibrary}"
      require('skip')
    '';

    withRuby = false;
    withPython3 = false;
  };

  home.file =
    let
      mirrored = [
        "lua"
        "colors"
        "after"
      ];
    in
    builtins.listToAttrs (
      map (n: {
        name = ".config/nvim/${n}";
        value.source = config.lib.skip.ergonomic ../../nvim/${n};
      }) mirrored
    );

  home.packages = [
    pkgs.neovim-remote

    # tree-sitter grammar compilation
    pkgs.tree-sitter
  ]
  # (on macOS, we presume that the command-line tools are installed)
  ++ (lib.optional pkgs.stdenv.hostPlatform.isLinux pkgs.stdenv.cc);
}
