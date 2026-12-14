{
  pkgs,
  codexHmModule,
  doomEmacsHmModule,
  ...
}:

{
  imports = [
    codexHmModule
    doomEmacsHmModule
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

  # Copy (not symlink) GUI apps into ~/Applications/Home Manager Apps so Spotlight indexes them
  targets.darwin.linkApps.enable = false;
  targets.darwin.copyApps.enable = true;

  home =
    let
      commonPackages = import ../packages { inherit pkgs; };
    in
    {
      packages = commonPackages;

      stateVersion = "22.05";
    };
}
