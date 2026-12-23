{ inputs, pkgs, ... }:

let
  agPkgs = inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  home.packages = with agPkgs; [
    google-antigravity
    # google-antigravity-ide
    google-antigravity-cli
  ];
}