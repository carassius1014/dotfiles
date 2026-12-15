{
  doomEmacsHmModule,
  pkgs,
}:

let
  inherit (pkgs) gctx;
in
{
  imports = [
    doomEmacsHmModule

    ../emacs
    ../haskell
    ../home-manager
    ../direnv
    ../git/gh.nix
    ../git

    (import ../zsh {
      inherit pkgs;
    })

    ./home/fcitx5.nix
    ./home/firefox.nix
    ./home/google-chrome.nix
    ./home/kitty.nix
    ./home/mako.nix
    ./home/packages.nix
    ./home/rofi.nix
    ./home/sway.nix
    ./home/tricorder.nix
    ./home/waybar
  ];

  home = {
    username = gctx.me.name;
    homeDirectory = "/home/${gctx.me.name}";

    stateVersion = "22.05";
  };

  xdg.userDirs = {
    enable = true;
    setSessionVariables = false;
  };
}
