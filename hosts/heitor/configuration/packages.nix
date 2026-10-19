{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    alacritty
    binutils
    dmidecode
    git
    gnumake
    libgccjit
    lsof
    lxqt.pavucontrol-qt
    pciutils
    vim
  ];

  # udisksctl
  services.udisks2.enable = true;
}
