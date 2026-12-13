{ pkgs, ... }:

# niri (scrollable-tiling Wayland compositor) for calmchy.
# The session shows up in LightDM next to XFCE / LXQt. The niri and Noctalia
# *configs* are not managed here — they live in ~/.config/niri and
# ~/.config/noctalia and are copied in by hand (see home/calmchy/).

{
  programs.niri.enable = true;

  # Noctalia (battery, power profile widgets) talks to these over D-Bus.
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  # Default LightDM session for calmchy. Same pattern as modules/desktops.nix;
  # users can still pick another session from the greeter.
  systemd.tmpfiles.settings."10-default-sessions"."/var/lib/AccountsService/users/calmchy"."f+" = {
    mode = "0600";
    user = "root";
    group = "root";
    argument = "[User]\nSession=niri\n";
  };
}