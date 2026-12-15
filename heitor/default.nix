{
  home-manager,
  llm-agents,
  nix-colors,
  nix-doom-emacs-unstraightened,
  nixpkgs,
  nur,
  pkgs,
  shisho,
  system,
  ...
}:

let
  ctx-overlay = import ./context { inherit nix-colors; };
  inherit (pkgs) gctx;
in
nixpkgs.lib.nixosSystem {
  inherit system;

  modules = [
    ./configuration.nix

    nur.modules.nixos.default

    shisho.nixosModules.default

    home-manager.nixosModules.home-manager
    {
      nixpkgs.overlays = [
        ctx-overlay
        llm-agents.overlays.shared-nixpkgs
        nur.overlays.default
      ];
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${gctx.me.name} = import ./home.nix {
        inherit pkgs;
        doomEmacsHmModule = nix-doom-emacs-unstraightened.homeModule;
      };
    }
  ];
}
