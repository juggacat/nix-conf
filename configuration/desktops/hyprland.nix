{ pkgs, ... }:

{
    programs.hyprland = {
        enable = true;
        withUWSM = true;
        xwayland.enable = true;
    };

    environment.systemPackages = with pkgs; [
        kitty
        rofi
        waybar
        mako
        wlogout

        hyprpaper
        hypridle
        hyprlock
        hyprlauncher
        hyprpolkitagent

        brightnessctl
        playerctl
        ddcutil

        kdePackages.partitionmanager
    ];

    systemd.user.services.hyprpolkitagent = {
        description = "hyprpolkitagent";
        wantedBy = [ "graphical-session.target" ];
        wants = [ "graphical-session.target" ];
        after = [ "graphical-session.target" ];
        serviceConfig = {
            Type = "simple";
            ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
            Restart = "on-failure";
            RestartSec = 1;
            TimeoutStopSec = 10;
        };
    };

    xdg.portal = {
        enable = true;
        xdgOpenUsePortal = true;
        config = {
            common = {
                default = [
                    "gtk"
                ];
            };
            hyprland = {
                default = [
                    "hyprland"
                    "gtk"
                ];
                "org.freedesktop.impl.portal.Secret" = [
                    "gnome-keyring"
                ];
            };
        };
    };
}
