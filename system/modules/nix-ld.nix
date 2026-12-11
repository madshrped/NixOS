{ pkgs, ... }:
{
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      zlib
      stdenv.cc.cc.lib
      fontconfig
      freetype
      libx11
      libxext
      libxrender
      libxtst
      libxi
      libxcursor
      libxrandr
      libxxf86vm
      libxinerama
      libGL
      libpulseaudio
      alsa-lib
      openal
      flite
      udev
    ];
  };
}
