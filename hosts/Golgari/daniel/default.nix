{
  ...
}:

{
  imports = [
    ./packages.nix
    ./config.nix
    ../../../shared/desktops/default.nix
  ];
  local.daniel.desktop.wayfire.enable = true;
}
