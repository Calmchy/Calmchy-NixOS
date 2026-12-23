{ ... }:

# Umbriel compositor, system side: installs it, registers the display-manager
# session (LightDM lists it for every user), enables graphics support and sets up
# xdg-desktop-portal-umbriel for screen capture/sharing.
# Per-user config is in home/common/umbriel.nix.

{
  programs.umbriel.enable = true;
  
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  # Binary cache so it isn't compiled locally.
  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };
}