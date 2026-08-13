{pkgs, lib, ... }:
{
  imports = [
    ./base.nix
  ];
  # Bootloader.
  boot.loader = {
    limine = {
      enable = true;
      secureBoot.enable = true;
    };
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };
  };

programs.dms-shell = {
  enable = true;

  systemd = {
    enable = true;             # Systemd service for auto-start
    restartIfChanged = true;   # Auto-restart dms.service when dms-shell changes
  };

  # Core features
  enableSystemMonitoring = true;     # System monitoring widgets (dgop)
  enableVPN = true;                  # VPN management widget
  enableDynamicTheming = true;       # Wallpaper-based theming (matugen)
  enableAudioWavelength = true;      # Audio visualizer (cava)
  enableCalendarEvents = true;       # Calendar integration (khal)
};
programs.niri.enable = true;
  environment.systemPackages = [pkgs.sbctl pkgs.xwayland-satellite];
  networking = {
    networkmanager.enable = true;
    wireless.enable = true;
  };
  hardware.bluetooth = {
    enable = true; # enables support for Bluetooth
    powerOnBoot = true;
  };
  security.rtkit.enable = true;
  boot.kernel.sysctl = {
    "net.ipv4.ip_forward" = 1;
  };
  hardware.graphics = {
    enable32Bit = true; # For 32 bit applications
    extraPackages = with pkgs; [
      rocmPackages.clr.icd
    ];
  };
  users.users.geoclue.extraGroups = [ "networkmanager" ];
  services = {
    pulseaudio.enable = false;
    printing.enable = true;
    geoclue2.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
#      alsa.support32Bit = true; - OpenBLAS hangs
      pulse.enable = true;
      jack.enable = true;
    };
    xserver = {
      enable = true;
      videoDrivers = [ "amdgpu" "intel" ];
      xkb = {
        layout = "gb";
        variant = "";
      };
    };
  };
  services.displayManager.defaultSession = lib.mkForce "niri";
}
