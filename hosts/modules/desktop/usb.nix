{ pkgs, ... }:

{
  # Enable USB Auto-mounting
  services.devmon.enable = true;
  services.udisks2.enable = true;

  services.gvfs = {
    enable = true;
    package = pkgs.gvfs;
  };

  services.pcscd.enable = true;

  environment.systemPackages = [
    pkgs.mediawriter
    pkgs.pcsc-tools
    pkgs.libfido2
    pkgs.opensc
  ];
}
