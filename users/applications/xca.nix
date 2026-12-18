{ pkgs, ... }:

{
  home.packages = with pkgs; [
    xca
  ];
}
