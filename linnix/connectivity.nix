{ ... }:
{

  # Wi-Fi: NetworkManager, managed through Plasma's Networks applet
  # (plasma-nm, installed by the Plasma 6 module)
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.backend = "iwd";

  # Bluetooth: BlueZ, managed through Plasma's Bluetooth applet and
  # System Settings page (bluedevil, installed by the Plasma 6 module)
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
