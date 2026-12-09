{ pkgs, ... }:

# Claude Code routed through OpenRouter.
# Key is read at runtime from ~/.config/openrouter/api-key (never in the repo/store).
# Set it with:  openrouter-set-key
# One-off model:  CLAUDE_OR_MODEL=<slug> CLAUDE_OR_FAST_MODEL=<slug> claude

let
  # --- models (OpenRouter slugs) --------------------------------------------
  mainModel = "openrouter/free"; # OpenRouter's free-model router
  fastModel = "openrouter/free";
  # --------------------------------------------------------------------------

  grep = "${pkgs.gnugrep}/bin/grep";

  claude-openrouter = pkgs.writeShellScriptBin "claude" ''
    # Already routed elsewhere (e.g. launched by fcc-claude): don't override it.
    if [ -n "''${ANTHROPIC_BASE_URL:-}" ]; then
      exec ${pkgs.claude-code}/bin/claude "$@"
    fi

    KEY_FILE="''${OPENROUTER_KEY_FILE:-$HOME/.config/openrouter/api-key}"

    if [ -z "''${OPENROUTER_API_KEY:-}" ] && [ -r "$KEY_FILE" ]; then
      OPENROUTER_API_KEY="$(${grep} -ao 'sk-or-v1-[A-Za-z0-9]*' "$KEY_FILE" | head -1)"
    fi

    if [ -z "''${OPENROUTER_API_KEY:-}" ]; then
      echo "claude: no valid OpenRouter key found. Run: openrouter-set-key" >&2
      exit 1
    fi

    export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
    export ANTHROPIC_API_KEY=""

    export ANTHROPIC_MODEL="''${CLAUDE_OR_MODEL:-${mainModel}}"
    export ANTHROPIC_SMALL_FAST_MODEL="''${CLAUDE_OR_FAST_MODEL:-${fastModel}}"
    export ANTHROPIC_DEFAULT_SONNET_MODEL="$ANTHROPIC_MODEL"
    export ANTHROPIC_DEFAULT_OPUS_MODEL="$ANTHROPIC_MODEL"
    export ANTHROPIC_DEFAULT_HAIKU_MODEL="$ANTHROPIC_SMALL_FAST_MODEL"

    export DISABLE_AUTOUPDATER=1
    export DISABLE_TELEMETRY=1

    exec ${pkgs.claude-code}/bin/claude "$@"
  '';

  openrouter-set-key = pkgs.writeShellScriptBin "openrouter-set-key" ''
    set -euo pipefail
    DIR="$HOME/.config/openrouter"
    FILE="$DIR/api-key"
    mkdir -p "$DIR"
    chmod 700 "$DIR"
    read -rsp "Paste OpenRouter API key (sk-or-v1-...): " RAW
    echo
    KEY="$(printf '%s' "$RAW" | ${grep} -ao 'sk-or-v1-[A-Za-z0-9]*' | tail -1 || true)"
    [ -n "$KEY" ] || { echo "No sk-or-v1-... key found in input, aborting." >&2; exit 1; }
    umask 077
    printf '%s\n' "$KEY" > "$FILE"
    chmod 600 "$FILE"
    echo "Saved ($(wc -c < "$FILE") bytes) to $FILE"
  '';
in
{
  home.packages = [
    claude-openrouter
    openrouter-set-key
    pkgs.uv   # needed by the FCC installer
  ];

  home.shellAliases = {
    cc = "claude";
    ccc = "claude --continue";
  };
}