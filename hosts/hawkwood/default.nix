{ nixpkgs, nixos-hardware, ... }:

let
  cross = import nixpkgs {
    localSystem = "x86_64-linux";
    crossSystem = "aarch64-linux";
  };
in
nixpkgs.lib.nixosSystem {
  modules = [
    nixos-hardware.nixosModules.raspberry-pi-3
    ./configuration.nix
    {
      boot.kernelPackages = cross.linuxPackagesFor (
        cross.callPackage "${nixos-hardware}/raspberry-pi/common/kernel.nix" { rpiVersion = 3; }
      );
    }
  ];
}
