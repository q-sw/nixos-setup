{
  description = "Configuration NixOS déclarative pour ThinkPad (Sway, Ghostty, Tmux, Neovim)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    keepass-sync = {
      url = "github:q-sw/keepass-sync";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hardening = {
      url = "github:q-sw/system-hardening/v0.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, disko, sops-nix, keepass-sync, hardening, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };

      sharedHomeManagerModule = {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.backupFileExtension = "backup";
        home-manager.extraSpecialArgs = { inherit inputs; };
        home-manager.sharedModules = [ hardening.homeManagerModules.firefox ];
        home-manager.users.qsw = import ./nixos/modules/home;
      };

      mkPortableImage =
        extraModules:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            sops-nix.nixosModules.sops
            keepass-sync.nixosModules.default
            hardening.nixosModules.workstation
            home-manager.nixosModules.home-manager
            sharedHomeManagerModule
            ./nixos/modules/system
            (
              { lib, ... }:
              {
                nixpkgs.hostPlatform = system;
                services.keepass-sync.enable = true;
                users.users.qsw.initialPassword = "qsw";
                services.getty.autologinUser = lib.mkDefault "qsw";
                environment.loginShellInit = ''
                  if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" -eq 1 ]; then
                    exec sway
                  fi
                '';
              }
            )
          ]
          ++ extraModules;
        };
    in
    {
      nixosConfigurations.thinkpad = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          disko.nixosModules.disko
          sops-nix.nixosModules.sops
          keepass-sync.nixosModules.default
          hardening.nixosModules.workstation
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.sharedModules = [ hardening.homeManagerModules.firefox ];
          }
          ./nixos/deployments/thinkpad
        ];
      };

      packages.${system} = {
        qcow2 =
          (mkPortableImage [
            disko.nixosModules.disko
            (
              { modulesPath, ... }:
              {
                imports = [ (modulesPath + "/profiles/qemu-guest.nix") ];
                environment.variables.WLR_NO_HARDWARE_CURSORS = "1";
                disko.memSize = 4096;
                disko.imageBuilder.imageFormat = "qcow2";
                disko.devices.disk.main = {
                  type = "disk";
                  imageName = "thinkpad-portable";
                  imageSize = "35G";
                  content = {
                    type = "gpt";
                    partitions = {
                      ESP = {
                        size = "512M";
                        type = "EF00";
                        content = {
                          type = "filesystem";
                          format = "vfat";
                          mountpoint = "/boot";
                          mountOptions = [ "umask=0077" ];
                        };
                      };
                      root = {
                        size = "100%";
                        content = {
                          type = "filesystem";
                          format = "ext4";
                          mountpoint = "/";
                        };
                      };
                    };
                  };
                };
              }
            )
          ]).config.system.build.diskoImages;

        iso = (mkPortableImage [ ]).config.system.build.images.iso;
      };

      formatter.${system} = pkgs.nixfmt;

      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          git
          nixfmt
          statix
          deadnix
          sops
          age
        ];
      };
    };
}
