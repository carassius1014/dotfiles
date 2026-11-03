{
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # build hawkwood (Raspberry Pi 3) closures locally
  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
}
