{
  pkgs,
  lib,
  inputs,
  ...
}:
let
  fluent-kde = pkgs.callPackage ./fluent-kde.nix { src = inputs.fluent-kde; };
  chromeDesktop = "google-chrome.desktop";
in {
  imports = [
    ./hardware-configuration.nix
    ./disk-config.nix
    ./boot.nix
  ];
  # ── Users ──────────────────────────────────────────────────────────────
  users.users.noa = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };
  users.users.lin = {
    isNormalUser = true;
  };

  # ── Desktop ────────────────────────────────────────────────────────────
  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  environment.systemPackages = (
    with pkgs;
    [
      fluent-kde
      # GTK side of the theme + icons
      fluent-gtk-theme
      fluent-icon-theme
      kdePackages.qtstyleplugin-kvantum
      kdePackages.discover

      google-chrome
      libreoffice-qt6-fresh
      hunspell
      hunspellDicts.nl_nl
    ]
  );

  # Make GTK apps follow the theme (GTK3/4 defaults + dconf for libadwaita/GTK4)
  programs.dconf.enable = true;
  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        gtk-theme = "Fluent-Dark";
        icon-theme = "Fluent-dark";
        color-scheme = "prefer-dark";
      };
    }
  ];
  environment.etc."xdg/gtk-3.0/settings.ini".text = ''
    [Settings]
    gtk-theme-name=Fluent-Dark
    gtk-icon-theme-name=Fluent-dark
    gtk-application-prefer-dark-theme=1
  '';
  environment.etc."xdg/gtk-4.0/settings.ini".text = ''
    [Settings]
    gtk-theme-name=Fluent-Dark
    gtk-icon-theme-name=Fluent-dark
    gtk-application-prefer-dark-theme=1
  '';
  # libadwaita/GTK4 ignores themes unless pointed at the theme's gtk-4.0 css
  environment.sessionVariables.GTK_THEME = "Fluent-Dark";

  # System-wide Plasma defaults (users can still override)
  environment.etc."xdg/Kvantum/kvantum.kvconfig".text = "[General]\ntheme=Fluent\n";
  environment.etc."xdg/kdeglobals".text = ''
    [KDE]
    LookAndFeelPackage=com.github.vinceliuice.Fluent-dark
    widgetStyle=kvantum
    [General]
    ColorScheme=FluentDark
  '';

  # ── Chrome: default and only browser ──────────────────────────────────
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

  # ── Flatpak / Flathub / Discover ──────────────────────────────────────
  services.flatpak.enable = true;
  systemd.services.flatpak-add-flathub = {
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    path = [ pkgs.flatpak ];
    serviceConfig.Type = "oneshot";
    script = ''
      flatpak remote-add --if-not-exists --system flathub \
        https://dl.flathub.org/repo/flathub.flatpakrepo
    '';
  };
  # Let lin manage flatpaks (system-wide) via Discover without admin auth
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (subject.user == "lin" &&
          action.id.indexOf("org.freedesktop.Flatpak.") == 0) {
        return polkit.Result.YES;
      }
    });
  '';

  system.stateVersion = "26.05";
}
