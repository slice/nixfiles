{
  config,
  lib,
  pkgs,
  server,
  ...
}:

{
  config = lib.mkIf (!server && pkgs.stdenv.hostPlatform.isLinux) {
    programs.firefox = {
      enable = true;
      configPath = "${config.xdg.configHome}/mozilla/firefox"; # (`home.stateVersion`)
      profiles.default = {
        search = {
          default = "Google";
          engines = {
            "Nix Packages" = {
              urls = [
                {
                  template = "https://search.nixos.org/packages";
                  params = [
                    {
                      name = "type";
                      value = "packages";
                    }
                    {
                      name = "query";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];

              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              definedAliases = [ "@np" ];
            };
            "Bing".metaData.hidden = true;
            "Amazon.com".metaData.hidden = true;
            "eBay".metaData.hidden = true;
          };

          force = true;
          order = [
            "Google"
            "DuckDuckGo"
          ];
        };
        settings = {
          "browser.compactmode.show" = true;
        };
      };
    };
  };
}
