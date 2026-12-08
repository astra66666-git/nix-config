{ config, pkgs, ... }:
{
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  xdg.portal = {
  enable = true;
  extraPortals = [
    pkgs.xdg-desktop-portal-gtk
   ];
  };

  programs.waybar.enable = true;
  security.polkit.enable = true;

  environment.systemPackages = with pkgs; [
    awww
    rofi
    rofimoji
    wtype
    cliphist
    lxqt.lxqt-policykit
    wl-clipboard
    mako
    grim
    slurp
    foot
    brightnessctl
  ];
}
