{ config, pkgs, ... }:
{
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.tumbler.enable = true;
  programs.thunar = {
    enable = true;
    plugins = with pkgs.xfce; [
      thunar-archive-plugin
    ];
 };
  environment.systemPackages = with pkgs; [
      file-roller
  ];
}
