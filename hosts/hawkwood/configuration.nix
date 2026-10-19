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

  fileSystems."/boot/firmware" = {
    device = "/dev/disk/by-label/FIRMWARE";
    fsType = "vfat";
  };

  hardware.raspberry-pi.firmware = {
    enable = true;
    uboot.enable = true;
    # the 30M FIRMWARE partition can't hold the Pi 4/5 blobs too
    package = pkgs.runCommand "raspberrypifw-pi3" { } ''
      src=${pkgs.raspberrypifw}/share/raspberrypi/boot
      dst=$out/share/raspberrypi/boot
      mkdir -p $dst
      cp -r $src/{bootcode.bin,start.elf,fixup.dat,bcm2710-rpi-3-b*.dtb,overlays} $dst
    '';
  };

  # INNO-MAKER CAM-IMX708AF isn't auto-detected.
  # No vc4-kms-v3d: vc4 hangs the Pi 3 on probe (rpi 6.18.50), and it's headless anyway.
  hardware.raspberry-pi.configtxt = {
    settings.all.camera_auto_detect = false;
    deviceTreeOverlays.all = [ { imx708 = { }; } ];
  };

  networking.hostName = "hawkwood";

  # SSID/PSK live only on the Pi (imperative config), not in this repo
  networking.wireless = {
    enable = true;
    interfaces = [ "wlan0" ];
    allowAuxiliaryImperativeNetworks = true;
  };

  environment.systemPackages = [
    # cam -l / cam -c1 --capture
    pkgs.libcamera
    # wpa_passphrase for writing imperative.conf
    pkgs.wpa_supplicant
  ];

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
    extraGroups = [
      "video"
      "wheel"
    ];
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
