{ ... }:

{
  imports = [
    ./niri.nix
    ./noctalia.nix
  ];

  home = {
    username = "calmchy";
    homeDirectory = "/home/calmchy";
    stateVersion = "26.05";
  };

  home.shellAliases = {
    update = "cd /home/shared/Calmchy-NixOS && git pull origin dev && sudo nixos-rebuild switch --flake .#nixos";
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  programs.home-manager.enable = true;
}