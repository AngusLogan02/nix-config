{ config, pkgs, ... }:

{
  programs.zsh.shellAliases = {
    gst = "git status";
    gp = "git push";
    gpl = "git pull";
    ga = "git add .";
    gcm = "git commit -m";

    nix-switch = "sudo nixos-rebuild switch --flake ~/Documents/nix-config/#acacia";
    hm-switch = "home-manager switch --flake ~/Documents/nix-config/#angus@acacia";
  };
}
