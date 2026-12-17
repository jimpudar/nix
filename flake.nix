{
  description = "Home Manager environments for my macOS accounts";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      system = "aarch64-darwin";
      mkHome = { username, homeDirectory, modules ? [ ], allowUnfree ? false }:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = allowUnfree;
          };
        in home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [
            {
              home.username = username;
              home.homeDirectory = homeDirectory;
              home.stateVersion = "26.11";
            }
            ./modules/common.nix
            ./modules/git.nix
            ./modules/neovim.nix
            ./modules/rootcell.nix
            ./modules/zsh.nix
            ./modules/ghostty.nix
          ] ++ modules;
        };
    in {
      homeConfigurations = {
        jmp = mkHome {
          username = "jmp";
          homeDirectory = "/Users/jmp";
          allowUnfree = true;
          modules = [ ./profiles/jmp.nix ];
        };

        work = mkHome {
          username = "jpudar-rvbd";
          homeDirectory = "/Users/jpudar-rvbd";
          modules = [ ./profiles/work.nix ];
        };
      };
    };
}
