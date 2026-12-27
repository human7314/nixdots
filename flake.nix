{
  description = "NixOS configuration for omen";

  inputs = {
    
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    qylock = {
      url = "github:Darkkal44/qylock";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, qylock, ... } @ inputs: 
  {
    nixosConfigurations.omen = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./configuration.nix
	
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "backup";
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.zero = import ./home.nix;
        }
	
	qylock.nixosModules.default
        
	({ pkgs, ... }: {
          
          environment.systemPackages = with pkgs; [
            bibata-cursors
          ];
          
          services.displayManager.sddm = {
            enable = true;
            wayland.enable = true;
            wayland.compositor = "kwin";
            autoNumlock = true;
            settings = {
              Theme = {
                CursorTheme = "Bibata-Modern-Classic";
                CursorSize = 16;
              };
            };
          };

          programs.qylock = {
            enable = true;
            theme = "winter";
            sddm.enable = true;
          };
        })
      ];
    };
  };
}
