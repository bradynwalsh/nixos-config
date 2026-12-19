{ inputs, config, lib, pkgs, ... }:

{
  imports = [
    ../applications/helix.nix
    ../applications/git.nix
    ../applications/jj.nix
    ../applications/bat.nix
    ../applications/eza.nix
    ../applications/lsp.nix
    ../applications/vscode.nix
    ../applications/discord.nix
    ../applications/openconnect.nix
    ../applications/duckdb.nix
    ../applications/wireshark.nix
    ../applications/7zip.nix
    ../applications/awscli.nix
    ../applications/zed.nix
    ../applications/xca.nix
    ../applications/xh.nix
    ../modules/terminal
    ../modules/desktop
    ../modules/kubedev
    ../modules/python
    ../modules/rust
    ../modules/julia
    ../modules/cdev
    ../modules/lean
    ../modules/ai
  ];

  home.username = "bradyn";
  home.homeDirectory = "/home/bradyn";
  home.stateVersion = "23.11";

  home.packages = [
    pkgs.btop
    pkgs.htop
    pkgs.glances
    pkgs.fd
    pkgs.fzf
    pkgs.wget
    pkgs.jq
    pkgs.yt-dlp
    pkgs.qrtool
  ];

  programs.home-manager.enable = true;

  home.persistence."/persist" = {
    directories = [
      "Documents"
      ".ssh"
      ".config/discord"
      ".local/share/keyrings"
      ".cache/flatpak"
      ".local/share/flatpak"
      ".var/app/com.valvesoftware.Steam"
      ".config/obsidian/Local Storage"
      ".config/obsidian/IndexedDB"
    ];

    files = [
      ".config/obsidian/obsidian.json"
    ];
  };
}
