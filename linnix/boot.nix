{
  pkgs,
  inputs,
  ...
}:
let
  mac-style-plymouth = pkgs.callPackage "${inputs.mac-style-plymouth}/package.nix" { };
in
{
  boot = {
    plymouth = {
      enable = true;
      theme = "mac-style";
      themePackages = [ mac-style-plymouth ];
    };

    tmp.cleanOnBoot = true;
    consoleLogLevel = 0;

    loader = {
      timeout = 3;
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = true;
        editor = false;
        configurationLimit = 100;
      };
    };

    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "loglevel=3"
      "i915.fastboot=1"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
    ];

    kernelModules = [
      "nct6775"
      "k10temp"
    ];

  };
}
