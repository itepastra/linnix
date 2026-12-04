{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.kdePackages.discover ];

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
  # Let lin install/update/remove flatpaks via Discover (not edit remotes)
  security.polkit.extraConfig = ''
    var allowed = [
      "org.freedesktop.Flatpak.app-install",
      "org.freedesktop.Flatpak.runtime-install",
      "org.freedesktop.Flatpak.app-update",
      "org.freedesktop.Flatpak.runtime-update",
      "org.freedesktop.Flatpak.app-uninstall",
      "org.freedesktop.Flatpak.runtime-uninstall",
    ];
    polkit.addRule(function(action, subject) {
      if (subject.user == "lin" &&
          allowed.indexOf(action.id) >= 0) {
        return polkit.Result.YES;
      }
    });
  '';
}
