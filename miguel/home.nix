{
  pkgs,
  codexHmModule,
  doomEmacsHmModule,
  mac-app-util,
  ...
}:

{
  imports = [
    codexHmModule
    doomEmacsHmModule
    mac-app-util.homeManagerModules.default
    ../codex
    ../emacs
    ../haskell
    ../home-manager
    ../direnv
    ../git/gh.nix
    ../git
    ../git/company.nix
    (import ../zsh { inherit pkgs; })
  ];

  home =
    let
      commonPackages = import ../packages { inherit pkgs; };
    in
    {
      packages = commonPackages;

      stateVersion = "22.05";
    };
}
