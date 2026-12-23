{ ... }:

# TwinDesk: https://github.com/InukaAsith/TwinDesk
# Module comes from the twindesk flake input (see flake.nix).

{
  programs.twindesk = {
    enable = true;

    # Only this user can run the setgid input helper (needed for mouse/keyboard
    # sharing on Wayland: niri/driftwm). Nobody is added to the input group.
    user = "manatad";

    # Opens TCP 47800, 47802 and UDP 47801, 5353 (mDNS).
    openFirewall = true;

    # Wayland mouse/keyboard sharing (/dev/uinput + helper wrapper).
    uinput = true;

    # Wi-Fi Direct helper (CAP_NET_ADMIN wrapper).
    enableWifiDirect = true;

    # Off on purpose: it builds v4l2loopback against your CachyOS kernel,
    # which can fail the whole rebuild. Set to true if you want Virtual camera.
    virtualCamera = false;
  };
}