{pkgs, lib, ... }:
{
  home = {
    username = "daniel";
    homeDirectory = "/home/daniel";
    stateVersion = "26.05";
    packages = (
      with lib.packagesFromDirectoryRecursive {
        inherit (pkgs) callPackage;
        directory = ./.. + "/packages";
      }; [
        crystal-remix-icon-theme
        darkcold-gtk-theme
        darkcold-kvantum-theme
        darkcold-plasma6-theme
        e17gtk-revolved
      ]);
  };
  wayland.windowManager.niri = {
  enable = true;
  systemd.enable = true;
  settings = {
  layout.default-column-width.proportion = 0.4;
  };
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
}
#
