{
  description = "NixOS config for calmchy";

  inputs = {
    nixpkgs.url = "git+https://github.com/NixOS/nixpkgs?ref=nixos-unstable";
    nix-fdm.url = "github:kreutzi/nix-FDM";

    home-manager = {
      url = "git+https://github.com/nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia's Quickshell fork. Deliberately NOT following our nixpkgs: it doesn't
    # compile against Qt 6.12, so it builds with its own pinned nixpkgs instead.
    noctalia-qs.url = "github:noctalia-dev/noctalia-qs";

    # Noctalia shell, Quickshell edition (matches the `qs -c noctalia-shell` niri config).
    # Pinned to the v4 tag: upstream main is now a native rewrite with a different IPC/config.
    noctalia = {
      url = "github:noctalia-dev/noctalia-shell/v4.7.6";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.noctalia-qs.follows = "noctalia-qs";
    };

    # Don't add nixpkgs.follows here: it breaks cache hits
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
  };

  outputs = { self, nixpkgs, home-manager, nix-cachyos-kernel, nix-fdm, antigravity-nix, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hosts/configuration.nix
        ./hosts/hardware-configuration.nix

        # CachyOS kernel overlay: pinned nixpkgs so the binary cache matches
        ({ pkgs, ... }: {
          nixpkgs.overlays = [ nix-cachyos-kernel.overlays.pinned ];
          boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore;

          environment.systemPackages = [
            # FDM's download URL is an unversioned "latest" file, so the hash pinned
            # in nix-FDM goes stale on each release. Override it here; on the next
            # mismatch, paste the "got:" value below.
            (nix-fdm.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
              src = pkgs.fetchurl {
                inherit (old.src) url;
                hash = "sha256-XLFyp12RtIuDC1JO/sojFXk0WJX833bVesaocwi9CDI=";
              };
            }))
          ];
        })

        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "bak";
            extraSpecialArgs = { inherit inputs; };

            users = {
              manatad = import ./home/manatad;  # developer, XFCE
              chyril = import ./home/chyril;    # gamer, LXQt
              calmchy = import ./home/calmchy;  # main, niri + noctalia shell
            };
          };
        }
      ];
    };
  };
}