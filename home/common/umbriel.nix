{ inputs, ... }:

# Umbriel, per-user side. Any user can import this file (calmchy now, manatad later).
#
# `settings` is deliberately NOT set: when it's omitted Umbriel loads its packaged
# config (sane keybinds, Noctalia launcher bindings). Setting it replaces that
# config, so you'd have to define all keybinds yourself. To customise later, add
# e.g.:
#   programs.umbriel.settings = {
#     general.autostart = [ "noctalia" ];
#     layout.gap = 5;
#     input.keyboard.layout = "us";
#     keybinds = { "Mod+Return" = "spawn:kitty"; "Mod+Q" = "close"; };
#   };
# or just edit ~/.config/umbriel/config.toml by hand (Umbriel reads it first).

{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel.enable = true;
}