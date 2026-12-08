{ pkgs, ... }:
{
  security.apparmor = {
    enable = true;
    killUnconfinedConfinables = true;
    packages = [ pkgs.apparmor-profiles ];

    policies = {
      "bin.vlc" = {
        state = "complain";
        profile = ''
          include <tunables/global>

          ${pkgs.vlc}/bin/vlc {
            include <abstractions/base>
            include <abstractions/audio>
            include <abstractions/X>
            include <abstractions/wayland>
            include <abstractions/fonts>
            include <abstractions/freedesktop.org>
            include <abstractions/nameservice>
            include "${pkgs.apparmorRulesFromClosure { name = "vlc"; } [ pkgs.vlc ]}"

            ${pkgs.vlc}/bin/.vlc-wrapped ixmr,
            ${pkgs.vlc}/bin/** ixmr,
            /nix/store/** mr,

            owner @{HOME}/.config/vlc/** rwk,
            owner @{HOME}/.cache/vlc/** rwk,
            owner @{HOME}/Videos/** r,
            owner @{HOME}/Music/** r,
            owner @{HOME}/Downloads/** r,
          }
        '';
      };

      "bin.libreoffice" = {
        state = "complain";
        profile = ''
          include <tunables/global>

          ${pkgs.libreoffice}/lib/libreoffice/program/soffice.bin {
            include <abstractions/base>
            include <abstractions/X>
            include <abstractions/wayland>
            include <abstractions/fonts>
            include <abstractions/freedesktop.org>
            include <abstractions/nameservice>
            include <abstractions/cups-client>
            include "${pkgs.apparmorRulesFromClosure { name = "libreoffice"; } [ pkgs.libreoffice ]}"

            /nix/store/** mr,

            owner @{HOME}/.config/libreoffice/** rwk,
            owner @{HOME}/.cache/libreoffice/** rwk,
            owner @{HOME}/Documents/** rwk,
            owner @{HOME}/Downloads/** rwk,
            owner /tmp/** rwk,
          }
        '';
      };

      "bin.pdfarranger" = {
        state = "complain";
        profile = ''
          include <tunables/global>

          ${pkgs.pdfarranger}/bin/pdfarranger {
            include <abstractions/base>
            include <abstractions/X>
            include <abstractions/wayland>
            include <abstractions/fonts>
            include <abstractions/freedesktop.org>
            include "${pkgs.apparmorRulesFromClosure { name = "pdfarranger"; } [ pkgs.pdfarranger ]}"

            ${pkgs.pdfarranger}/bin/.pdfarranger-wrapped ixmr,
            ${pkgs.pdfarranger}/bin/** ixmr,
            /nix/store/** mr,

            owner @{HOME}/.config/pdfarranger/** rwk,
            owner @{HOME}/Documents/** rw,
            owner @{HOME}/Downloads/** rw,
          }
        '';
      };

      "bin.file-roller" = {
        state = "complain";
        profile = ''
          include <tunables/global>

          ${pkgs.file-roller}/bin/file-roller {
            include <abstractions/base>
            include <abstractions/X>
            include <abstractions/wayland>
            include <abstractions/fonts>
            include <abstractions/freedesktop.org>
            include "${pkgs.apparmorRulesFromClosure { name = "file-roller"; } [ pkgs.file-roller ]}"

            ${pkgs.file-roller}/bin/.*-wrapped ixmr,
            /nix/store/** mr,

            owner @{HOME}/.config/file-roller/** rwk,
            owner @{HOME}/Downloads/** rwk,
            owner @{HOME}/Documents/** rwk,
            owner /tmp/** rwk,
          }
        '';
      };

      "bin.localsend" = {
        state = "complain";
        profile = ''
          include <tunables/global>

          ${pkgs.localsend}/bin/localsend_app {
            include <abstractions/base>
            include <abstractions/X>
            include <abstractions/wayland>
            include <abstractions/fonts>
            include <abstractions/nameservice>
            include "${pkgs.apparmorRulesFromClosure { name = "localsend"; } [ pkgs.localsend ]}"

            ${pkgs.localsend}/bin/** ixmr,
            /nix/store/** mr,
            /dev/tty rw,

            network inet stream,
            network inet dgram,
            network inet6 stream,
            network inet6 dgram,

            owner @{HOME}/Downloads/** rw,
            owner @{HOME}/.local/share/org.localsend.localsend_app/** rwk,
          }
        '';
      };
    };
  };

  services.dbus.apparmor = "enabled";
}
