{ pkgs, ... }:
let
  mkGuiProfile = {
    pkg,
    bin ? "bin/${pkg.pname}",
    extraRules ? "",
  }: {
    state = "enforce";
    profile = ''
      include <tunables/global>

      ${pkg}/${bin} {
        include <abstractions/base>
        include <abstractions/X>
        include <abstractions/wayland>
        include <abstractions/fonts>
        include <abstractions/freedesktop.org>
        include <abstractions/nameservice>
        include "${pkgs.apparmorRulesFromClosure { name = pkg.pname; } [ pkg ]}"

        ${pkg}/bin/** ix,
        ${pkg}/lib/** ix,
        /nix/store/** mr,
        ${extraRules}
      }
    '';
  };
in
{
  security.apparmor = {
    enable = true;
    killUnconfinedConfinables = true;
    enableCache = false;
    packages = [ pkgs.apparmor-profiles ];

    policies = {
      "bin.vlc" = mkGuiProfile {
        pkg = pkgs.vlc;
        extraRules = ''
          include <abstractions/audio>
          /etc/machine-id r,
          /sys/devices/** r,
          owner @{HOME}/.config/vlc/** rwk,
          owner link /home/astra/.config/vlc/** -> /home/astra/.config/vlc/**,
          owner @{HOME}/.cache/vlc/** rwk,
          owner /home/astra/.cache/mesa_shader_cache/** rwk,
          owner /home/astra/.local/share/vlc/** rwk,
          owner @{HOME}/{Videos,Music,Downloads}/** r,
        '';
      };

      "bin.libreoffice" = mkGuiProfile {
        pkg = pkgs.libreoffice;
        bin = "lib/libreoffice/program/soffice.bin";
        extraRules = ''
          include <abstractions/cups-client>
          owner @{HOME}/.config/libreoffice/** rwk,
          owner @{HOME}/.cache/libreoffice/** rwk,
          owner @{HOME}/{Documents,Downloads}/** rwk,
          owner /tmp/** rwk,
        '';
      };

      "bin.pdfarranger" = mkGuiProfile {
        pkg = pkgs.pdfarranger;
        extraRules = ''
          /nix/store/*-python3-*/bin/python3* ix,
          /nix/store/*-python3-*/bin/python* ix,
          /dev/shm/** rwkl,
          owner /tmp/** rwk,
          owner /run/user/1000/dconf/** rwk,
          /home/astra/.config/dconf/** r,
          /home/astra/ r,
          /home/astra/.config/pdfarranger/** rwk,
          owner /home/astra/{Documents,Downloads}/** rw,
        '';
      };

      "bin.file-roller" = mkGuiProfile {
        pkg = pkgs.file-roller;
        extraRules = ''
          /dev/udmabuf rw,
          /sys/devices/** r,
          owner /run/user/1000/dconf/** rwk,
          /home/astra/.config/dconf/** r,
          /home/astra/.config/gtk-3.0/bookmarks r,
          /home/astra/ r,
          owner /home/astra/.cache/mesa_shader_cache/** rwk,
          owner @{HOME}/.config/file-roller/** rwk,
          owner @{HOME}/{Documents,Downloads}/** rwk,
          owner /tmp/** rwk,
        '';
      };

      "bin.localsend" = mkGuiProfile {
        pkg = pkgs.localsend;
        bin = "bin/localsend_app";
        extraRules = ''
          ${pkgs.localsend}/app/localsend/localsend_app ixmr,
          ${pkgs.localsend}/app/** mr,
          /nix/store/*-coreutils-*/bin/coreutils ix,
          /dev/tty rw,
          /dev/udmabuf rw,
          /sys/devices/** r,
          /sys/fs/cgroup/** r,
          /proc/sys/vm/max_map_count r,
          /proc/*/mountinfo r,
          /proc/*/cgroup r,
          owner /run/user/1000/dconf/** rwk,

          network inet stream,
          network inet dgram,
          network inet6 stream,
          network inet6 dgram,
          network netlink raw,

          /home/astra/.config/dconf/user r,
          /home/astra/.config/dconf/** r,
          owner /home/astra/.cache/mesa_shader_cache/** rwk,
          owner /home/astra/Downloads/** rw,
          owner /home/astra/.local/share/org.localsend.localsend_app/** rwk,
        '';
      };
    };
  };

  services.dbus.apparmor = "enabled";
}
