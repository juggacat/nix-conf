{ pkgs, ... }:

{
    boot = {
        kernelPackages = pkgs.linuxPackages_latest;

        kernelParams = [
            "boot.shell_on_fail"
            "usbcore.autosuspend=-1"
            "quiet"
            "udev.log_priority=3"
            "rd.systemd.show_status=auto"
            "splash"
        ];

        initrd = {
            verbose = false;
            systemd.enable = true;
        };

        plymouth.enable = true;

        loader = {
            efi.canTouchEfiVariables = true;
            
            timeout = 15;
            
            limine = {
                enable = true;
                secureBoot.enable = true;
            };
        };
    };
}