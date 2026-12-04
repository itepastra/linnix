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
    ./performance.nix
    ./connectivity.nix
  ];

  # ── Users ──────────────────────────────────────────────────────────────
  users.users.noa = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDehPFoo1yNfTS8PdK98KqcLqe4p+gjbV8DE9Gb3j3s6h3aWbGQdSkk4v68FXb1IjaIFpSNKmxhUSfdbkrzjsW0XhDDJ75EIjNpYRIZWlLJrtMbPUvgDBAHocvpWY8AZs1TuxCC2NnCbfo+inNQv+fkIe9Tmh16A8RIAHRxBOyO6KOlOog9hBuBwk4T2Z0hMWCTmMWZean/J4qtMcHiMTmjZg/wx3fk5GNVItyjKWlTBghgzxV1YTsNNTha9wuDVAM3o5fTR8/XvJXyMxinB4DgxcK+x1v+3DwYaEXIKSTMOY7SMJxnMEV9klU8904J0MHyrDHOERvnY6W68T5aNbW7Q1A5Pz6hsTrqUG0p3hEIgwSQNnt5/p0Q/nLNXs3X7xEp+u9KwEoPp/u8Zq/m9cbKtNyAAYFZWDhyV6odenNLcL812uhgC9MMTvWGNkpcbTbGRSORwH820viccJILpHAvqsZc2DuS6axasoTTf1tR/uoN5I80Jj3pL2dvr86D5SIxustloKEkK8+CweG+hFJC4gaOp7z7O3ugjkWDOPjfiJfaZoLvxZ+E7z4v+hCJaEWGrYdiX6HHFT7flL4oMczxuUE05SSRwH3n+RNw4X9Rbjm9Fx50imY1PuqA5Ex+iD3xD2V/Fv7TeNrAiltnZhy7AIY6zt81ED+i2QRYveZqiw== openpgp:0xACFC4FF3"
    ];
    hashedPassword = "$y$j9T$7bX.j2Trh00qwgWScWBhP.$zMW1cTs2tVbcAWyzLoaxRXByuiEG0Ek/0j/9J7jViF2";
  };
  users.users.lin = {
    isNormalUser = true;
    hashedPassword = "$y$j9T$GrfUUvX8DcAZYA48C.TNm0$wnEMdcpqBPzdFkDGTo7zRPsLnjuMVJfbJYBCZD0DBq1";
  };

  networking.hostName = "linnix";

  services = {
    openssh = {
      enable = true;
      settings.PasswordAuthentication = false;
      settings.KbdInteractiveAuthentication = false;
      openFirewall = true;
    };
  };

  system.stateVersion = "26.05";
}
