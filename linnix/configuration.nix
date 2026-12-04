{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./disk-config.nix
    ./boot.nix
    ./desktop.nix
    ./chrome.nix
    ./flatpak.nix
    ./security.nix
  ];

  # ── Users ──────────────────────────────────────────────────────────────
  users.users.noa = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };
  users.users.lin = {
    isNormalUser = true;
  };

  system.stateVersion = "26.05";
}
