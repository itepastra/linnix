{ pkgs, ... }:
{
  # ── Memory ─────────────────────────────────────────────────────────────
  # Compressed RAM swap: far faster than the SSD swapfile and saves writes
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };
  boot.kernel.sysctl = {
    "vm.swappiness" = 150; # prefer zram over dropping page cache
    "vm.page-cluster" = 0;
    "vm.vfs_cache_pressure" = 50;
  };
  services.earlyoom.enable = true; # kill the hog before the desktop freezes

  # ── Storage ────────────────────────────────────────────────────────────
  services.fstrim.enable = true;
  services.journald.settings.Journal = {
    SystemMaxUse = "100M";
    RuntimeMaxUse = "50M";
  };


  # ── Graphics (Intel iGPU: hardware video decode / VA-API) ──────────────
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [ intel-media-driver ];
  };

  # ── Keep rebuilds from making the desktop sluggish ─────────────────────
  nix.daemonCPUSchedPolicy = "idle";
  nix.daemonIOSchedClass = "idle";
  nix.settings.auto-optimise-store = true;

  # ── Less background work ───────────────────────────────────────────────
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
    khelpcenter
    krdp
  ];
  # No file indexing (Baloo is a constant CPU/disk hog on slow machines)
  environment.etc."xdg/baloofilerc".text = ''
    [Basic Settings]
    Indexing-Enabled=false
  '';
}
