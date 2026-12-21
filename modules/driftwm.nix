{ inputs, ... }:

# driftwm session for calmchy. Registers the "driftwm" entry in LightDM next to
# niri / XFCE / LXQt and sets up portals, polkit and keyring for it.
# The compositor config itself lives in home/common/driftwm.nix.
# Does not change calmchy's default session: that stays niri (modules/niri.nix).

{
  imports = [ inputs.driftwm.nixosModules.default ];

  programs.driftwm.enable = true;
}