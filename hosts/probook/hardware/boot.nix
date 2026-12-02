{
  inputs,
  lib,
  config,
  pkgs,
  ...
}
: {
  boot.loader.systemd-boot.enable = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
}
