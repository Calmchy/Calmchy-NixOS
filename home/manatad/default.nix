{ pkgs, ... }:

{
  imports = [
    ./packages.nix
    ./php.nix
    ./ciscoPacketTracer.nix
    ./xfce.nix
    ./flatpak.nix
    ./claude-code.nix
    ./antigravity.nix
    ./opencode.nix
    # ../common/niri.nix # replace by umbriel
    ../common/umbriel.nix
    ../common/driftwm.nix
    ../common/noctalia.nix
    ../common/mpd.nix
    ../common/fdm.nix
    ../common/zsh.nix
  ];

  home = {
    username = "manatad";
    homeDirectory = "/home/manatad";
    stateVersion = "26.05";

    sessionPath = [ "$HOME/.local/bin" ];   # <-- add this (fcc-*, headroom, rtk live here)

    sessionVariables = {
      ANDROID_HOME = "/home/manatad/Android/Sdk";
      ANDROID_SDK_ROOT = "/home/manatad/Android/Sdk";
      CHROME_EXECUTABLE = "${pkgs.librewolf}/bin/librewolf";  # carried over unchanged from hosts/configuration.nix
    };
  };

  # home/manatad/home.nix  
  home.shellAliases = {
    update = "cd /home/shared/Calmchy-NixOS && git pull origin dev && sudo nixos-rebuild switch --flake .#nixos";
  };

  programs.home-manager.enable = true;
}