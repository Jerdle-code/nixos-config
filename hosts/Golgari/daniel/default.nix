{
  ...
}:

{
  imports = [
    ./packages.nix
    ./config.nix
    ../../../shared/desktops/default.nix
    ../../../shared/daniel.nix
  ];
  local.daniel.desktop.wayfire.enable = true;
}
