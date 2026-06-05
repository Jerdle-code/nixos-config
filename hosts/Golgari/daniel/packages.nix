{
  pkgs,
  lib,
  ...
}:
{
  home.packages =
    (with pkgs; [
      libreoffice-still
      fastfetch
      conky
      kitty
      geany
      pcmanfm-qt
    ]);
}
