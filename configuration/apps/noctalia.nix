{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    quickshell
    pywalfox-native
    adw-gtk3
    nwg-look
    kdePackages.qt6ct
    (python3.withPackages (python-pkgs: with python-pkgs; [
        pandas
        requests
    ]))
    gnome-keyring
  ];
}