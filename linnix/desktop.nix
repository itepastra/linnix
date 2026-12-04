{
  pkgs,
  inputs,
  ...
}:
let
  fluent-kde = pkgs.callPackage ./fluent-kde.nix { src = inputs.fluent-kde; };
  fluent-cursors = pkgs.runCommand "fluent-cursors" { src = inputs.fluent-icon-theme-src; } ''
    mkdir -p $out/share/icons
    cp -r $src/cursors/dist $out/share/icons/Fluent-cursors
    cp -r $src/cursors/dist-dark $out/share/icons/Fluent-dark-cursors
  '';
in
{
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
      fluent-cursors
      # GTK side of the theme + icons
      fluent-gtk-theme
      fluent-icon-theme
      kdePackages.qtstyleplugin-kvantum

      libreoffice-qt
      hunspell
      hunspellDicts.nl_nl
    ]
  );

  # GTK: the adaptive "Fluent" theme ships both light and dark CSS, and
  # Plasma's GTK sync (kde-gtk-config) picks light/dark to match the global
  # theme. Nothing here may pin dark (no GTK_THEME, no prefer-dark).
  programs.dconf.enable = true;
  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        gtk-theme = "Fluent";
        icon-theme = "Fluent";
      };
    }
  ];
  environment.etc."xdg/gtk-3.0/settings.ini".text = ''
    [Settings]
    gtk-theme-name=Fluent
    gtk-icon-theme-name=Fluent
  '';
  environment.etc."xdg/gtk-4.0/settings.ini".text = ''
    [Settings]
    gtk-theme-name=Fluent
    gtk-icon-theme-name=Fluent
  '';

  # Plasma global theme: light/dark switching. The values below are the
  # first-login defaults (dark); Plasma rewrites them when the theme switches.
  environment.etc."xdg/Kvantum/kvantum.kvconfig".text = "[General]\ntheme=Fluent\n";
  # KDE reads the real colours from [Colors:*] groups in kdeglobals; naming
  # ColorScheme alone is not enough (that gave light backgrounds with light
  # text). Append the groups from the scheme file to the defaults.
  environment.etc."xdg/kdeglobals".source =
    pkgs.runCommand "kdeglobals"
      {
        defaults = ''
          [KDE]
          LookAndFeelPackage=com.github.vinceliuice.Fluent-dark
          DefaultLightLookAndFeel=com.github.vinceliuice.Fluent-light
          DefaultDarkLookAndFeel=com.github.vinceliuice.Fluent-dark
          widgetStyle=kvantum-dark

          [General]
          ColorScheme=FluentDark

          [Icons]
          Theme=Fluent-dark

        '';
        passAsFile = [ "defaults" ];
      }
      ''
        cat $defaultsPath > $out
        awk '/^\[/{skip = ($0 == "[General]" || $0 == "[KDE]")} !skip' \
          ${fluent-kde}/share/color-schemes/FluentDark.colors >> $out
      '';
  # Plasma shell theme (panel, start menu, popups) comes from plasmarc
  environment.etc."xdg/plasmarc".text = ''
    [Theme]
    name=Fluent-dark
  '';
  environment.etc."xdg/kwinrc".text = ''
    [org.kde.kdecoration2]
    library=org.kde.kwin.aurorae
    theme=__aurorae__svg__Fluent-dark
  '';
  environment.etc."xdg/kcminputrc".text = ''
    [Mouse]
    cursorTheme=Fluent-dark-cursors
  '';

}
