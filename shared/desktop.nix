{pkgs, ... }:
{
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
  environment.systemPackages = [pkgs.sbctl];
  networking = {
    networkmanager.enable = true;
    wireless.enable = true;
  };
  services = {
    pulseaudio.enable = false;
    printing.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };
  };
  hardware.bluetooth = {
    enable = true; # enables support for Bluetooth
    powerOnBoot = true;
  };
  security.rtkit.enable = true;
  boot.kernel.sysctl = {
    "net.ipv4.ip_forward" = 1;
  };

  # Enable the X11 windowing system.

  services = {
    xserver = {
      enable = true;
      videoDrivers = [ "amdgpu" "intel" ];
    };
   displayManager = {
  sddm = {
    enable = true;
    wayland.enable = true;
  };
};
  };
  hardware.graphics = {
    enable32Bit = true; # For 32 bit applications
    extraPackages = with pkgs; [
      rocmPackages.clr.icd
    ];
  };
  users.users.geoclue.extraGroups = [ "networkmanager" ];
}
