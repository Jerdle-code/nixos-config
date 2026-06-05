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
  environment.systemPackages = [pkgs.sbctl];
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
      alsa.support32Bit = true;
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
    greetd = {
      enable = true;
      settings = {
        default_session = {
          user = "greeter";
          # Runs regreet inside a minimal cage compositor instance
          command = "${lib.getExe pkgs.cage} -s -- ${lib.getExe pkgs.regreet}";
        };
      };
    };
  };
  home = {
    username = "daniel";
    homeDirectory = "/home/daniel";
    stateVersion = "26.05";
    packages = (
      with lib.packagesFromDirectoryRecursive {
        inherit (pkgs) callPackage;
        directory = ./. + "/../packages";
      }; [
        crystal-remix-icon-theme
        darkcold-gtk-theme
        darkcold-kvantum-theme
        darkcold-plasma6-theme
        e17gtk-revolved
      ]);
  };
  programs = {
      git = {
      enable = true;
      settings = {
        user = {
          name = "Jerdle-code";
          email = "danielamdurer@gmail.com";
        };
        credential.helper = "${pkgs.git.override { withLibsecret = true; }}/bin/git-credential-libsecret";
      };
    };
    zsh = {
      enable = true;
      initContent = "fastfetch";
      enableVteIntegration = true;
      oh-my-zsh = {
        enable = true;
        theme = "tjkirch";
      };
    };
  };
  programs.home-manager.enable = true;
}
