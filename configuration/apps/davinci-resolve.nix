{ pkgs ? import <nixpkgs> {} }:

{
    pkgs.buildFHSUserEnv {
    name = "resolve-env";
    targetPkgs = with pkgs; [ davinci-resolve ];
    multiPkgs = true;
    }
}
