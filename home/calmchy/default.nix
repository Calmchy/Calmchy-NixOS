{ pkgs, ... }:

{
  imports = [
    ./packages.nix
    # ../common/niri.nix # replace by umbriel
    ../common/driftwm.nix
    ../common/noctalia.nix
    ../common/umbriel.nix
    ../common/zsh.nix
  ];

  home = {
    username = "calmchy";
    homeDirectory = "/home/calmchy";
    stateVersion = "26.05";
  };

  home.packages = [ pkgs.thunar ];   # Mod+E in niri

  home.shellAliases = {
    update = "cd /home/shared/Calmchy-NixOS && git pull origin dev && sudo nixos-rebuild switch --flake .#nixos";
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  programs.home-manager.enable = true;
}