{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # IDE / editors
    arduino
    # godot_4
    vscodium
    zed-editor
    inputs.rscode.packages.${pkgs.stdenv.hostPlatform.system}.default   # rscode
    # netbeans
    android-studio

    # android
    # android-tools

    # clipboard (lets Claude Code paste screenshots)
    xclip

    # compilers / interpreters
    jdk25
    (lib.lowPrio jdk8)   # lowPrio: jdk25 wins the shared files (java, javac, keytool...)
    clang
    (lib.lowPrio dart)   # flutter already bundles a Dart SDK; keep this as a fallback `dart` command

    # framework
    flutter

    # Python and Jupyter Notebook
    (python3.withPackages (ps: with ps; [
      tomlkit
      jupyter
      notebook
      numpy
      pandas
      matplotlib
      pillow
    ]))

    # database
    sqlite
    mariadb.client
    dbeaver-bin

    # container / virt
    # (virt-manager itself comes from programs.virt-manager in modules/virtualisation.nix)
    docker-compose
    virt-viewer
    spice
    spice-gtk
    spice-protocol
    virtio-win
    win-spice

    # diagrams
    dia
    drawio

    # Client
    tailscale

    # remote access
    rustdesk
    tigervnc

    # Apps
    # handbrake
    # libreoffice
    # kdePackages.kdenlive
    # gajim
    # gimp
    ventoy-full-gtk
    libresprite

    # multi-agent tooling
    tmux
    zellij
    qsv
    jq
    fx
  ];
}
