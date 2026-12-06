{ pkgs, ... }:

{
  imports = [
    ./modules/fonts.nix
    ./modules/yazi.nix
    ./modules/nvf/nvf.nix
    ./modules/winboat.nix
    ./modules/ly.nix
    ./modules/plasma.nix
    ./modules/niri.nix
    ./modules/shell/zsh.nix
    ./modules/printing.nix
    ./modules/network-stuff.nix
    ./modules/nix-ld.nix
    #./modules/keyd/keyd.nix
  ];

  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "ventoy-1.1.07"
      "electron-40.10.5"
    ];
  };
  environment = {
    systemPackages = with pkgs; [
      neovim
      wget
      xwayland-satellite
      wl-clipboard
      kdePackages.partitionmanager

      busybox
      net-tools
    ];
  };
}
