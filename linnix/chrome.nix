{ lib, pkgs, ... }:
let
  chromeDesktop = "google-chrome.desktop";
in
{
  environment.systemPackages = [ pkgs.google-chrome ];

  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "google-chrome" ];

  xdg.mime.defaultApplications = {
    "text/html" = chromeDesktop;
    "x-scheme-handler/http" = chromeDesktop;
    "x-scheme-handler/https" = chromeDesktop;
    "x-scheme-handler/about" = chromeDesktop;
    "x-scheme-handler/unknown" = chromeDesktop;
  };
  environment.sessionVariables.BROWSER = "google-chrome-stable";

  # Chrome enterprise policy (managed): uBlock Origin Lite + Dutch spellcheck
  environment.etc."opt/chrome/policies/managed/policy.json".text = builtins.toJSON {
    ExtensionInstallForcelist = [
      "ddkjiahejlhfcafbddmgiahcphecmpfh;https://clients2.google.com/service/update2/crx"
    ];
    SpellcheckEnabled = true;
    SpellcheckLanguage = [ "nl" ];
    DefaultBrowserSettingEnabled = false;
  };
}
