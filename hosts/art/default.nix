{
    imports = [
        ./desktop-hardware.nix
        ./hostname.nix
    ];

    fileSystems."/home/cat/Games" = {
        device = "/dev/disk/by-uuid/ae7f22e8-9a6a-429a-b45a-0bafd96b8885";
        fsType = "ext4";
        options = [ "rw" "nofail" ];
    };
}