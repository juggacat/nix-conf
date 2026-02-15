
{ config, pkgs, inputs, ... }: 

let
    username = "cat";
in {
   users.users.${username} = {
    isNormalUser = true; 
    description = "cat";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
  };

  hjem.users.${username} = {
    directory = "/home/${username}";
    files = {
    };
  };
}