{ pkgs, lib, inputs, ... }:

# Noctalia shell (Quickshell edition). Settings live in ~/.config/noctalia and
# are managed by hand, so programs.noctalia-shell (HM module) is not used and no
# systemd unit is enabled: niri's autostart.kdl already runs `qs -c noctalia-shell`.

let
  system = pkgs.stdenv.hostPlatform.system;

  # The fork (noctalia-qs) doesn't compile against Qt 6.12, so fork + shell are built
  # with noctalia-qs's own pinned nixpkgs. Upstream quickshell can't replace it:
  # Noctalia needs Quickshell.Niri / PwAudioSpectrum, which only the fork has.
  qsPkgs = inputs.noctalia-qs.inputs.nixpkgs.legacyPackages.${system};
  qsBase = inputs.noctalia-qs.packages.${system}.default;

  # An older Qt can't load the *system* Mesa from /run/opengl-driver (newer glibc),
  # so point EGL/DRI at Mesa from the same old nixpkgs (the nixGL trick).
  mesaGl = qsPkgs.mesa.drivers or qsPkgs.mesa;

  runtimeDeps = with qsPkgs; [
    brightnessctl cliphist ddcutil wlsunset wl-clipboard wlr-randr imagemagick wget python3
  ];

  qtmm = qsPkgs.qt6.qtmultimedia;
  qtb = qsPkgs.qt6.qtbase;

  # Wrapped `qs`, so the bare `qs -c noctalia-shell` in niri's autostart and keybinds
  # gets graphics, helper tools and QtMultimedia too.
  noctalia-qs = qsPkgs.symlinkJoin {
    name = "${qsBase.name}-wrapped";
    paths = [ qsBase ];
    nativeBuildInputs = [ qsPkgs.makeWrapper ];
    postBuild = ''
      for b in qs quickshell; do
        wrapProgram $out/bin/$b \
          --set __EGL_VENDOR_LIBRARY_FILENAMES ${mesaGl}/share/glvnd/egl_vendor.d/50_mesa.json \
          --set LIBGL_DRIVERS_PATH ${mesaGl}/lib/dri \
          --prefix PATH : ${lib.makeBinPath runtimeDeps} \
          --prefix QML2_IMPORT_PATH : ${qtmm}/${qtb.qtQmlPrefix} \
          --prefix QT_PLUGIN_PATH : ${qtmm}/${qtb.qtPluginPrefix}
      done
    '';
  };

  noctalia = qsPkgs.callPackage "${inputs.noctalia}/nix/package.nix" {
    quickshell = noctalia-qs;
    version = "4.7.6";
  };
in
{
  home.packages = [
    noctalia      # `noctalia-shell` launcher (qs with the shell config pre-set)
    noctalia-qs   # plain `qs`, used by the niri keybinds / ipc calls
  ];

  # Make `qs -c noctalia-shell` resolve to the packaged shell.
  xdg.configFile."quickshell/noctalia-shell".source = "${noctalia}/share/noctalia-shell";
}