{ pkgs, ... }:

{
    programs.niri = {
        enable = true;
    };

    environment.systemPackages = with pkgs; [
        nautilus
    ];

    xdg.portal = {
        enable = true;
        xdgOpenUsePortal = true;
        config = {
            common = {
                default = [
                    "gtk"
                ];
            };
            niri = {
                default = [
                    "gnome"
                    "gtk"
                ];
                "org.freedesktop.impl.portal.Secret" = [
                    "gnome-keyring"
                ];
            };
        };
    };
}
