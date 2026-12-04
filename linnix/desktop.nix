{
  pkgs,
  inputs,
  ...
}:
let
  fluent-kde = pkgs.callPackage ./fluent-kde.nix { src = inputs.fluent-kde; };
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
      # GTK side of the theme + icons
      fluent-gtk-theme
      fluent-icon-theme
      kdePackages.qtstyleplugin-kvantum

      libreoffice-qt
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
    widgetStyle=kvantum-dark
    AnimationDurationFactor=0.5
    [General]
    ColorScheme=FluentDark
    [Icons]
    Theme=Fluent-dark
  '';
  # Plasma shell theme (panel, start menu, popups) comes from plasmarc,
  # not from the colour scheme
  environment.etc."xdg/plasmarc".text = ''
    [Theme]
    name=Fluent-dark
  '';
  environment.etc."xdg/kwinrc".text = ''
    [org.kde.kdecoration2]
    library=org.kde.kwin.aurorae
    theme=__aurorae__svg__Fluent-dark
  '';

}
