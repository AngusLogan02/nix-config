{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland.settings = {
    input = {
      "kb_model" = "pc104";
      "kb_layout" = "gb";
      touchpad = {
        "natural_scroll" = true;
        "scroll_factor" = 0.2;
      };
    };

    monitor = "eDP-1, 1920x1080@60, 0x0, 1";

    animation = "global, 1, 1, default";
  };

  home.pointerCursor = {
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 16;
  };

  gtk = {
    enable = true;

    theme = {
      package = pkgs.flat-remix-gtk;
      name = "Flat-Remix-GTK-Grey-Darkest";
    };

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };

    font = {
      name = "Sans";
      size = 11;
    };
  };
}
