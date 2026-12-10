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
      alsa.support32Bit = true; - OpenBLAS hangs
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
   virtualisation.virtualbox.host.enable = true;
   users.extraGroups.vboxusers.members = [ "daniel" ];
}
