{
  description = "dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs-darwin.url = "github:nixos/nixpkgs/nixpkgs-26.05-darwin";

    darwin = {
      url = "github:lnl7/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };

    nur.url = "github:nix-community/NUR";

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    codex.url = "github:herp-inc-hq/codex/release-26.05";

    nix-colors.url = "github:misterio77/nix-colors";

    mac-app-util.url = "github:hraban/mac-app-util";

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };

    llm-agents.url = "github:numtide/llm-agents.nix";

    nix-doom-emacs-unstraightened = {
      url = "github:marienz/nix-doom-emacs-unstraightened";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    let
      forAllSystems =
        f:
        inputs.nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ] (
          system: f inputs.nixpkgs.legacyPackages.${system}
        );
    in
    {
      nixosConfigurations =
        let
          system = "x86_64-linux";
          pkgs = import inputs.nixpkgs {
            inherit system;
            config.allowUnfree = true;
            overlays = [
              (import ./context)
              inputs.llm-agents.overlays.shared-nixpkgs
            ];
          };
        in
        {
          heitor = import ./heitor (inputs // { inherit pkgs system; });
          hawkwood = import ./hawkwood inputs;
        };

      darwinConfigurations =
        let
          system = "aarch64-darwin";
          pkgs = import inputs.nixpkgs {
            inherit system;
            config.allowUnfree = true;
            overlays = [
              (import ./context)
              inputs.llm-agents.overlays.shared-nixpkgs
            ];
          };
        in
        {
          GTPC26001 = import ./miguel (
            inputs
            // {
              inherit pkgs system;
              mac-app-util = inputs.mac-app-util;
            }
          );
        };

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell { buildInputs = [ pkgs.just ]; };
      });

      formatter = forAllSystems (pkgs: pkgs.nixfmt);
    };
}
