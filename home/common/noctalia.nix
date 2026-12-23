{ pkgs, inputs, ... }:

# Noctalia v5: native Wayland/OpenGL ES shell (no Qt, no Quickshell).
# The flake input follows our nixpkgs, so it links the same Mesa/PAM as the system.
# Config is NOT managed by Nix: copy home/common/noctalia-config.toml to
# ~/.config/noctalia/config.toml. niri's autostart.kdl runs `noctalia`.

{
  home.packages = [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}