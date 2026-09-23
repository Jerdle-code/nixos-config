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

  # str/num/bool → single argument
  screenshot-path = "~/Screenshots/%Y-%m-%d %H-%M-%S.png";
  layout.gaps = 16;
  layout.shadow.draw-behind-window = true;

  # _props → named properties: offset x=0 y=5
  layout.shadow.offset._props = { x = 0; y = 5; };

  # _children → ordered/repeated children
  layout.preset-column-widths._children = [
    { proportion = 0.3; }
    { proportion = 0.45; }
  ];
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
