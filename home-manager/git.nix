{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Angus Logan";
      user.email = "angus.logan@baronsview.com";
      init.defaultBranch = "main";
      push.autoSetupRemote = true;
    };
  };
}
