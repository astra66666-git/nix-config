{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
  git
  wget
  curl
  vim
  nano
  htop
  geany
  gearlever
  firefox
  pdfarranger
  vlc
  fastfetch
  localsend
  libreoffice-fresh
  hunspell
  hunspellDicts.en_US
  fish
  hplipWithPlugin
  ];
}
