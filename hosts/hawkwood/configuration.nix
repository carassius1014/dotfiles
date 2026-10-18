{ pkgs, ... }:

let
  inherit (pkgs) gctx;
  sshKeys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKJz+v1nBLCcGPsw5glmHTvvX5YkJNQruk1yoweAjwC0 carassius1014@GTPC26001"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKYhicPqB9APArptYJL6efn36l/DossyYo5+zjSJOJFt carassius1014@heitor"
  ];
in
{
  imports = [ ./hardware-configuration.nix ];

  nixpkgs.overlays = [ (import ../common/overlays/context.nix) ];

  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  # ponytail: only the Pi 3 wifi blob, not all of linux-firmware (SD space)
  hardware.firmware = [ pkgs.raspberrypiWirelessFirmware ];

  networking.hostName = "hawkwood";

  # SSID/PSK live only on the Pi (imperative config), not in this repo
  networking.wireless = {
    enable = true;
    interfaces = [ "wlan0" ];
    allowAuxiliaryImperativeNetworks = true;
  };

  # wpa_passphrase for writing imperative.conf
  environment.systemPackages = [ pkgs.wpa_supplicant ];

  # hawkwood.local
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    publish = {
      enable = true;
      addresses = true;
    };
  };

  services.openssh.enable = true;

  # deploy target: nixos-rebuild --target-host root@hawkwood.local
  users.users.root.openssh.authorizedKeys.keys = sshKeys;

  users.users.${gctx.me.name} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = sshKeys;
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.gc = {
    automatic = true;
    options = "--delete-older-than 7d";
  };

  system.stateVersion = "26.05";
}
