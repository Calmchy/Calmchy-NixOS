{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kdePackages.kate
    # Optional: includes ktexteditor components for root/sudo saving support
    kdePackages.ktexteditor
    kdePackages.konsole
    kdePackages.bluedevil

    gamescope

    # Steam, for chyril only, with Proton-GE available inside it
    (steam.override {
      extraEnv.STEAM_EXTRA_COMPAT_TOOLS_PATHS = "${proton-ge-bin.steamcompattool}";
    })

    # Windows programs outside Lutris
    wineWow64Packages.stagingFull
    winetricks

    cemu
    azahar
    melonds
    mgba
    dolphin-emu
    ppsspp-sdl
    pcsx2
    eden
    ryubing
    nestopia-ue
  ];
}
