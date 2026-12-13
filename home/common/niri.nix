{ pkgs, ... }:

# Apps that the existing ~/.config/niri config (copied manually) calls.
# The config itself is NOT managed by Nix yet. To adopt it later, drop the
# files in ./niri/ and add: xdg.configFile."niri".source = ./niri;

{
  home.packages = with pkgs; [
    xwayland-satellite   # autostart: X11 apps under niri
    capitaine-cursors    # cursor theme set in misc.kdl
    brightnessctl
    mpvpaper             # GPU-decoded live wallpaper backend

    # The keybind calls the Debian-style binary name; nixpkgs ships `brave`.
    (writeShellScriptBin "brave-browser-stable" ''exec ${brave}/bin/brave "$@"'')
  ];
}