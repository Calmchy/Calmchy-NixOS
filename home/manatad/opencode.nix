{ pkgs, ... }:

# OpenCode (https://opencode.ai) with DeepSeek V4.1 Flash Free as the default model.
#
# First run:   opencode        then   /connect  ->  OpenCode  ->  sign in
# (the login is stored in ~/.local/share/opencode, never in this repo)
# Switch model any time inside the TUI with /models.

let
  # Model IDs use the format  opencode/<model-id>  (see opencode.ai/docs/console/models)
  defaultModel = "opencode/deepseek-v4.1-flash-free";
in
{
  home.packages = [ pkgs.opencode ];

  # ~/.config/opencode/opencode.json  (generated, read-only)
  xdg.configFile."opencode/opencode.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    model = defaultModel;
  };

  home.shellAliases = {
    oc = "opencode";
  };
}