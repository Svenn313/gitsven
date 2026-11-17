{ config, lib, pkgs, inputs, ... }:
{
  imports = [ inputs.umbriel.nixosModules.default ];

  security.polkit.enable              = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.swaylock      = {};

  # Upstream tests broken in the Nix sandbox (dbus-run-session) -> disable them via meson
  programs.umbriel.portalPackage =
    inputs.umbriel.inputs.xdg-desktop-portal-umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
      mesonFlags = (old.mesonFlags or []) ++ [ "-Dtests=false" ];
      doCheck = false;
    });

  environment.systemPackages = with pkgs; [
    brightnessctl
    imagemagick
    ffmpeg
    python3
    kdePackages.dolphin
    grim
    bibata-cursors
    xwayland-satellite
  ];
}
