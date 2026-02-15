{ pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    
    overrides = {
      global = {
        Context.sockets = ["wayland" "!x11" "!fallback-x11"];

        Environment = {
          XCURSOR_PATH = "/run/host/user-share/icons:/run/host/share/icons";
          GTK_THEME = "Adwaita:dark";
        };
      };
    };

    packages = [
      "org.vinegarhq.Sober"
      "org.vinegarhq.Vinegar"
      "md.obsidian.Obsidian"
      "io.mrarm.mcpelauncher"
    ];
  };
}
