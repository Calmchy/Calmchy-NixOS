{ lib, pkgs, ... }:

# appimage-run for the whole system (also the binfmt handler for ./Foo.AppImage).
#
# appimage-run can only unpack SquashFS. Some AppImages (e.g. Eden) use DwarFS
# and fail with "Can't find a valid SQUASHFS superblock", so the wrapper below
# unpacks those itself and passes everything else to appimage-run unchanged.
#
# The `pt` launcher for Cisco Packet Tracer is in home/manatad/ciscoPacketTracer.nix

let
  base = pkgs.appimage-run.override {
    extraPkgs = p: with p; [
      libxshmfence
      # Cisco Packet Tracer
      libpng
      icu
      libxkbcommon
      (p.libxkbfile or p.xorg.libxkbfile)
      nss
      nspr
      alsa-lib
      krb5
      libpulseaudio
      fontconfig
      freetype
      zlib
      dbus
      openssl
      libglvnd
    ];
  };

    # Official prebuilt binary: nixpkgs' dwarfs fails to compile on this system
  dwarfs-bin =
    let
      src = pkgs.fetchurl {
        url = "https://github.com/mhx/dwarfs/releases/download/v0.15.8/dwarfs-universal-0.15.8-Linux-x86_64";
        hash = "sha256-DtZt+C+btmccH4mEBP9NV8JjRgB41G26yO+52O7Ccbc=";
      };
    in
    pkgs.runCommand "dwarfs-bin-0.15.8" { } ''
      install -Dm755 ${src} $out/bin/dwarfsextract
    '';

  wrapper = pkgs.writeShellScriptBin "appimage-run" ''
    set -euo pipefail

    # Tools for this script only; the original PATH is restored before launching
    orig_path=$PATH
    PATH=${lib.makeBinPath (with pkgs; [
      binutils-unwrapped
      coreutils
      dwarfs-bin
      gawk
      squashfs-tools
    ])}

    passthrough() {
      PATH=$orig_path exec ${base}/bin/appimage-run "$@"
    }

    # No file, or an appimage-run option such as -x / -w
    if [ "$#" -eq 0 ] || [ ! -f "$1" ]; then passthrough "$@"; fi

    img=$(realpath "$1")

    # Only type 2 AppImages ("AI\x02" at byte 8) can carry DwarFS
    magic=$(od -An -tx1 -j8 -N3 "$img" | tr -d ' \n')
    if [ "$magic" != "414902" ]; then passthrough "$@"; fi

    # The filesystem starts where the ELF runtime ends
    offset=$(LC_ALL=C readelf -h "$img" | awk -F: '
      /Start of section headers/  { off = $2 + 0 }
      /Size of section headers/   { size = $2 + 0 }
      /Number of section headers/ { num = $2 + 0 }
      END { print off + size * num }')
    if unsquashfs -s -o "$offset" "$img" >/dev/null 2>&1; then passthrough "$@"; fi

    shift
    hash=$(sha256sum "$img" | cut -d' ' -f1)
    cache="''${XDG_CACHE_HOME:-$HOME/.cache}/appimage-run"
    appdir="$cache/dwarfs-$hash"

    if [ ! -d "$appdir" ]; then
      mkdir -p "$cache"
      tmp=$(mktemp -d "$appdir.XXXXXX")
      trap 'rm -rf "$tmp"' EXIT
      echo "Extracting DwarFS AppImage $(basename "$img")"
      dwarfsextract -i "$img" -O auto -o "$tmp"
      chmod 755 "$tmp"
      mv "$tmp" "$appdir"
      trap - EXIT
    fi

    export APPIMAGE="$img" APPDIR="$appdir" ARGV0="$img" OWD="$PWD"
    # Avoid Qt version mismatches with the system's plugins
    unset QT_PLUGIN_PATH

    # These bundle their own libraries, so they run outside the FHS sandbox
    PATH=$orig_path exec "$appdir/AppRun" "$@"
  '';
in
{
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = wrapper;
  };
}
