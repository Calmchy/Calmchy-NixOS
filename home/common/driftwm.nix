{ pkgs, inputs, ... }:

# driftwm: trackpad-first infinite-canvas Wayland compositor.
# Installed through driftwm's own Home Manager module (package, xwayland-satellite,
# portals, and ~/.config/driftwm/config.toml). The LightDM/greeter session entry
# comes from modules/driftwm.nix, since a user-level module can't register one.
#
# Unlike niri/noctalia, this config IS managed by Nix: edit `settings` below.
# It's plain TOML, so keys map 1:1 to config.reference.toml in the driftwm repo.
# Anything not set here falls back to driftwm's built-in defaults.

{
  imports = [ inputs.driftwm.homeManagerModules.default ];

  wayland.windowManager.driftwm = {
    enable = true;

    settings = {
      # Same shell as the niri session.
      autostart = [ "noctalia" ];

      xwayland.enabled = true;
    };
  };
}