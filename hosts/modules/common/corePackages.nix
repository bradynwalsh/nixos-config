{ config, lib, pkgs, ... }:

{
  programs.git.enable = true;
  programs.ssh.startAgent = true;
  programs.ssh.enableAskPassword = true;
  programs.fish.enable = true;

  environment.systemPackages = [
    # Nice to have system utilities
    pkgs.ripgrep
    pkgs.unzip
    pkgs.p7zip

    # Needed for secrets management
    pkgs.sops
    pkgs.age
    pkgs.ssh-to-age

    pkgs.wireguard-tools
  ];

  users.defaultUserShell = pkgs.fish;
}
