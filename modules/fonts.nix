{ config, pkgs, ... }:
{
  fonts.packages = with pkgs; [
    noto-fonts
    font-awesome
    noto-fonts-color-emoji
    fira-code
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
    ];
  }
