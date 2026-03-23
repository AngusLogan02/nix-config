{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland.settings = {
    "$mainMod" = "SUPER";
    bind = [
      "$mainMod, T, exec, wezterm"
      "$mainMod, Q, killactive"
      "$mainMod, Z, exec, wezterm"
      "$mainMod, B, exec, firefox"

      "$mainMod, H, movefocus, l"
      "$mainMod, J, movefocus, d"
      "$mainMod, K, movefocus, u"
      "$mainMod, L, movefocus, r"

      ", XF86MonBrightnessDown, exec, brightnessctl s 10%-"
      ", XF86MonBrightnessUp, exec, brightnessctl s 10%+"
    ]
    ++ (builtins.concatLists (
      builtins.genList (
        i:
        let
          ws = i + 1;
        in
        [
          "$mainMod, code:1${toString i}, workspace, ${toString ws}"
          "$mainMod SHIFT, code:1${toString i}, movetoworkspace, ${toString ws}"
        ]
      ) 9
    ));
  };
}
