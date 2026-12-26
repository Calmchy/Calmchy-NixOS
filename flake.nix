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

    # Noctalia v5: native C++/OpenGL ES shell (no Qt/Quickshell).
    # Follows our nixpkgs so it links the same Mesa/PAM as the system; builds locally.
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # driftwm: infinite-canvas Wayland compositor. Follows our nixpkgs so it shares
    # glibc with the system Mesa driver (its own docs recommend this).
    driftwm = {
      url = "github:malbiruk/driftwm";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # TwinDesk: share mouse/keyboard/clipboard/files/screens between computers.
    # Ships its own NixOS module (firewall ports, setgid input wrapper, etc).
    twindesk = {
      url = "github:InukaAsith/TwinDesk";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbriel.url = "github:noctalia-dev/umbriel";

    # RSCode: VS Code rebuilt in Rust. Its flake wraps the prebuilt release archive.
    rscode = {
      url = "git+https://github.com/rokartur/rscode?shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Don't add nixpkgs.follows here: it breaks cache hits
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
  };

  outputs = { self, nixpkgs, home-manager, nix-cachyos-kernel, nix-fdm, antigravity-nix, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/configuration.nix
        ./hosts/hardware-configuration.nix
        inputs.twindesk.nixosModules.default
        inputs.umbriel.nixosModules.default

        # CachyOS kernel overlay: pinned nixpkgs so the binary cache matches
        ({ pkgs, ... }: {
          nixpkgs.overlays = [ nix-cachyos-kernel.overlays.pinned ];
          boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-x86_64-v3;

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
              manatad = import ./home/manatad;  # developer, XFCE,Umbriel & DriftWM with Noctalia
              chyril = import ./home/chyril;    # gamer, LXQt
              calmchy = import ./home/calmchy;  # tester, testing new setup like DE/WM
            };
          };
        }
      ];
    };
  };
}
