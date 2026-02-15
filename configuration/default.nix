{
    imports = [
        ./boot.nix
        ./users.nix
        ./packages
        ./services
        ./desktops
        ./apps
        ./hjem
    ];

    time.timeZone = "America/New_York";
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    
    nixpkgs.config.allowUnfree = true;
        
    networking.networkmanager.enable = true;
    
    hardware = {
        graphics.enable = true;
        graphics.enable32Bit = true;
        bluetooth.enable = true;
    };

    security = {
        polkit.enable = true;
        rtkit.enable = true;

        pam.loginLimits = [
        { domain = "*"; type = "soft"; item = "nofile"; value = "65536"; }
        { domain = "*"; type = "hard"; item = "nofile"; value = "1048576"; }
        ];

        sudo.extraRules = [
            {
                users = ["ALL"];
                commands = [
                    { command = "/run/current-system/sw/bin/nixos-rebuild"; options = [ "NOPASSWD" ]; }
                    { command = "/run/current-system/sw/bin/reboot"; options = [ "NOPASSWD" ]; }
                    { command = "/run/current-system/sw/bin/poweroff"; options = [ "NOPASSWD" ]; }
                ];
            }
        ];
    };

    system.stateVersion = "25.05";
}