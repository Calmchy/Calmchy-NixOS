{ config, pkgs, ... }:

# System-wide packages shared by every user.
# Per-user packages live in home/<user>/ (home-manager):
#   manatad -> development + XFCE extras
#   chyril  -> gaming + LXQt extras

{
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [ "ventoy-gtk3-1.1.18" ];

  # programs.fish = {
  #   enable = true;
  #   interactiveShellInit = ''
  #     fish_add_path -g $HOME/.local/bin
  #     oh-my-posh init fish --config $HOME/.poshthemes/if_tea.omp.json | source
  #     set -g fish_greeting ""
  #   '';
  # };

  environment.systemPackages = with pkgs; [
    # web
    wget
    curl
    git

    # larp
    fastfetch
    htop
    btop
    nvtopPackages.full
    cmatrix
    cava
    nyancat
    tty-clock

    # files
    zip
    unzip
    p7zip
    gparted
    xarchiver
    file-roller
    rar
    unrar
    smartmontools
    util-linux
    nvme-cli


    # hardware / desktop utilities
    lm_sensors
    xdotool
    atril
    wl-mirror
    awww
    ffmpeg
    brightnessctl
    capitaine-cursors    # cursor theme set in misc.kdl
    brightnessctl
    mpvpaper             # GPU-decoded live wallpaper backend

    # compilers / interpreters
    jdk25

    # text editor
    vim
    micro

    # browser
    librewolf
    brave

    # apps
    clementine
    thunderbird
    obs-studio
    mpv
    vlc
    kitty
    gnome-disk-utility
    baobab
    flatpak
    gnome-software
    telegram-desktop
    veracrypt
    rufin
    rmpc
    kdePackages.okular
    # figma-linux

    # misc
    ani-cli
    syncplay
    pciutils
    mesa-demos
    hunspell
    hunspellDicts.en_US
    oh-my-posh
    chafa
    libsecret
    gnome-keyring
    seahorse
    ueberzugpp
    zenity
  ];
}
