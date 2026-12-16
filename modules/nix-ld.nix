{ pkgs, ... }:

# Lets downloaded generic Linux binaries (uv-managed Python, wheels) run on NixOS.
{
  environment.localBinInPath = true;   # puts ~/.local/bin in PATH for every user and shell

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
      openssl
      libffi

      # Official Godot 4.8 Linux binary (nixpkgs only has 4.7.2).
      # It dlopens these at startup; without them it dies with
      # "libX11.so.6 / libwayland-client.so.0 / libfontconfig.so.1: cannot open shared object file".
      fontconfig
      freetype
      libx11
      libxcursor
      libxext
      libxi
      libxinerama
      libxrandr
      libxrender
      libxcb
      libxkbcommon
      wayland
      libdecor
      libGL
      vulkan-loader
      alsa-lib
      libpulseaudio
      dbus
      udev
    ];
  };
}