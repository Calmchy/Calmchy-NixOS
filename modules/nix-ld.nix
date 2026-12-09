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
    ];
  };
}