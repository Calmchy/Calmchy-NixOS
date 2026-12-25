{ config, lib, pkgs, ... }:

let
  # change this name to switch themes
  poshTheme = "if_tea";
in
{
  home.packages = with pkgs; [
    lsd
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autocd = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    historySubstringSearch = {
      enable = true;
      searchUpKey = [ "^[[A" "^[OA" ];
      searchDownKey = [ "^[[B" "^[OB" ];
    };

    history = {
      size = 10000;
      save = 10000;
      ignoreDups = true;
      share = true;
    };

    oh-my-zsh = {
      enable = true;
      theme = "";                       # Oh My Posh draws the prompt
      plugins = [ "git" "sudo" ];
    };

    shellAliases = {
      ls = "lsd";
      l = "lsd -l";
      la = "lsd -a";
      lla = "lsd -la";
      ll = "lsd -la";
      lt = "lsd --tree";
      c = "clear";
      jctl = "journalctl -p 3 -xb";
    };

    initContent = lib.mkMerge [
      (lib.mkOrder 850 ''
        source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
        zstyle ':completion:*' menu no
        zstyle ':fzf-tab:complete:cd:*' fzf-preview 'lsd -1 --color=always $realpath'
      '')
      ''
        export PATH="$HOME/.local/bin:$PATH"

        eval "$(${pkgs.oh-my-posh}/bin/oh-my-posh init zsh --config "/home/shared/.poshthemes/${poshTheme}.omp.json")"

        fastfetch
      ''
    ];
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultOptions = [ "--layout=reverse" "--margin=1" "-i" ];
  };
}

# { config, lib, pkgs, ... }:

# {
#   programs.zsh = {
#     enable = true;
#     enableCompletion = true;
#     autocd = true;                      # type a folder name to cd into it
#     autosuggestion.enable = false;       # gray suggestions, accept with →
#     syntaxHighlighting.enable = false;   # colors commands as you type

#     # type part of a command, then press ↑ / ↓
#     historySubstringSearch = {
#       enable = true;
#       searchUpKey = [ "^[[A" "^[OA" ];
#       searchDownKey = [ "^[[B" "^[OB" ];
#     };

#     history = {
#       size = 10000;
#       save = 10000;
#       ignoreDups = true;
#       share = true;
#     };

#     oh-my-zsh = {
#       enable = true;
#       theme = "agnoster";
#       plugins = [ 
# 	"git"
# 	"sudo"
# 	"zsh-autosuggestions"
# 	"zsh-syntax-highlighting" 
#       ];       # press Esc twice to add sudo
#     };

#     shellAliases = {
#       ll = "eza -a --no-user --long";
#       la = "eza -lah";
#       lt = "eza --tree --level=2";
#       c = "clear";
#       jctl = "journalctl -p 3 -xb";
#     };

#     initContent = lib.mkMerge [
#       # fzf-tab: searchable Tab menu, loaded after Oh My Zsh sets up completion
#       (lib.mkOrder 850 ''
#         source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
#         zstyle ':completion:*' menu no
#         zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
#       '')
#       ''
#         export PATH="$HOME/.local/bin:$PATH"
#         DEFAULT_USER="${config.home.username}"
#       ''
#     ];
#   };

#   programs.eza = {
#     enable = true;
#     enableZshIntegration = true;
#     icons = "auto";
#     git = true;
#     extraOptions = [ "--group-directories-first" ];
#   };

#   programs.fzf = {
#     enable = true;
#     enableZshIntegration = true;        # Ctrl+R history, Ctrl+T files
#     defaultOptions = [ "--layout=reverse" "--margin=1" "-i" ];
#     colors = {
#       "fg" = "#cdd6f4";
#       "fg+" = "#89b4fa";
#       "bg" = "-1";
#       "bg+" = "-1";
#       "pointer" = "#89b4fa";
#       "prompt" = "#6c7086";
#     };
#   };
# }

# { config, lib, pkgs, ... }:

# let
#   agnosterzak = pkgs.fetchurl {
#     url = "https://raw.githubusercontent.com/zakaziko99/agnosterzak-ohmyzsh-theme/312f93f00b199d6c2506221f8366a7f216023100/agnosterzak.zsh-theme";
#     hash = "sha256-sDs94aFyCXsM8mldcFwQGLdy/0VDVi5iTJcqnlBw3uI=";
#   };

#   zshCustom = pkgs.linkFarm "zsh-custom" [
#     { name = "themes/agnosterzak.zsh-theme"; path = agnosterzak; }
#   ];
# in
# {
#   home.packages = with pkgs; [
#     lsd
#     acpi    # the theme uses it for battery level on laptops
#   ];

#   programs.zsh = {
#     enable = true;
#     enableCompletion = true;
#     autocd = true;
#     autosuggestion.enable = true;
#     syntaxHighlighting.enable = true;

#     historySubstringSearch = {
#       enable = true;
#       searchUpKey = [ "^[[A" "^[OA" ];
#       searchDownKey = [ "^[[B" "^[OB" ];
#     };

#     history = {
#       size = 10000;
#       save = 10000;
#       ignoreDups = true;
#       share = true;
#     };

#     oh-my-zsh = {
#       enable = true;
#       custom = "${zshCustom}";
#       theme = "agnosterzak";
#       plugins = [ "git" "sudo" ];
#     };

#     shellAliases = {
#       ls = "lsd";
#       l = "lsd -l";
#       la = "lsd -a";
#       lla = "lsd -la";
#       ll = "lsd -la";
#       lt = "lsd --tree";
#       c = "clear";
#       jctl = "journalctl -p 3 -xb";
#     };

#     initContent = lib.mkMerge [
#       (lib.mkOrder 850 ''
#         source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
#         zstyle ':completion:*' menu no
#         zstyle ':fzf-tab:complete:cd:*' fzf-preview 'lsd -1 --color=always $realpath'
#       '')
#       ''
#         export PATH="$HOME/.local/bin:$PATH"
#         fastfetch
#       ''
#     ];
#   };

#   programs.fzf = {
#     enable = true;
#     enableZshIntegration = true;
#     defaultOptions = [ "--layout=reverse" "--margin=1" "-i" ];
#   };
# }

# { config, lib, pkgs, ... }:

# {
#   home.packages = with pkgs; [
#     lsd
#   ];

#   programs.zsh = {
#     enable = true;
#     enableCompletion = true;
#     autocd = true;
#     autosuggestion.enable = true;
#     syntaxHighlighting.enable = true;

#     historySubstringSearch = {
#       enable = true;
#       searchUpKey = [ "^[[A" "^[OA" ];
#       searchDownKey = [ "^[[B" "^[OB" ];
#     };

#     history = {
#       size = 10000;
#       save = 10000;
#       ignoreDups = true;
#       share = true;
#     };

#     oh-my-zsh = {
#       enable = true;
#       theme = "";                       # Powerlevel10k draws the prompt
#       plugins = [ "git" "sudo" ];
#     };

#     plugins = [
#       {
#         name = "powerlevel10k";
#         src = pkgs.zsh-powerlevel10k;
#         file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
#       }
#     ];

#     shellAliases = {
#       ls = "lsd";
#       l = "lsd -l";
#       la = "lsd -a";
#       lla = "lsd -la";
#       ll = "lsd -la";
#       lt = "lsd --tree";
#       c = "clear";
#       jctl = "journalctl -p 3 -xb";
#     };

#     initContent = lib.mkMerge [
#       (lib.mkOrder 850 ''
#         source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
#         zstyle ':completion:*' menu no
#         zstyle ':fzf-tab:complete:cd:*' fzf-preview 'lsd -1 --color=always $realpath'
#       '')
#       ''
#         export PATH="$HOME/.local/bin:$PATH"

#         # Powerlevel10k Lean style
#         source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/config/p10k-lean.zsh

#         POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(os_icon dir vcs newline prompt_char)
#         POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=(status command_execution_time background_jobs time newline)
#         POWERLEVEL9K_VCS_PREFIX='%fon '
#         POWERLEVEL9K_COMMAND_EXECUTION_TIME_PREFIX='%ftook '
#         POWERLEVEL9K_TIME_PREFIX='%fat '

#         fastfetch
#       ''
#     ];
#   };

#   programs.fzf = {
#     enable = true;
#     enableZshIntegration = true;
#     defaultOptions = [ "--layout=reverse" "--margin=1" "-i" ];
#   };
# }