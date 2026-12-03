# when using lon[1] instead of flakes, home-manager can be used (with the
# correct pinned versions of nixpkgs and home-manager itself) like this:
#
#   nix-shell --run 'home-manager switch -v --show-trace -f ~/src/prj/nixfiles/home/standalone.nix'
#
# [1]: http://github.com/nikstur/lon
{ ... }:

let
  system = builtins.currentSystem;
  isLinux = (system == "aarch64-linux" || system == "x86_64-linux");
  username = "skip";
  homeDirectory = if isLinux then "/home/${username}" else "/Users/${username}";
in
{
  imports = [ ./home.nix ];

  home.username = username;
  home.homeDirectory = homeDirectory;

  # we can't add `specialArgs` (via e.g. `extraSpecialArgs`) since we're not
  # instantiating home-manager ourselves. instead, we rely on `nix-shell`, and
  # it doesn't seem like you can inject args/exprs thru the cli. inject into
  # module args via `_module.args`.
  _module.args = {
    server = false;
    ergonomic = true;
    ergonomicRepoPath = "${homeDirectory}/src/prj/nixfiles";
  };
}
