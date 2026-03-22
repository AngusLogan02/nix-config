{ config, pkgs, ... }:

{
    imports = [
     ./binds.nix
     ./settings.nix
    ];

    wayland.windowManager.hyprland.enable = true;
    home.sessionVariables.NIXOS_OZONE_WL = "1";
}
