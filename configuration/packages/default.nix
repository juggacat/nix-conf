{ pkgs, ... }:

{
  imports = [
    ./flatpak.nix
    ./fonts.nix
  ];
  
  programs = {
    fish.enable = true;
    firefox.enable = true;
    steam.enable = true;
    nix-ld.enable = true;
    dconf.enable = true;
  };

  environment.systemPackages = with pkgs; [
    git
    vim
    neovim
    vscodium
    brave
    vesktop
    spotify
    fastfetch
    alacritty
    zip
    unzip
    unrar
    pavucontrol
    btop
    wget
    lutris
    steam-run
    protonup-qt
    mcpelauncher-ui-qt
  ];
}
