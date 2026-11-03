{ pkgs, ... }:

{
  home.packages =
    let
      commonPackages = import ../../packages { inherit pkgs; };
    in
    with pkgs;
    [
      adwaita-icon-theme
      libnotify
      simulide
      symbola
      xdg-utils
    ]
    ++ commonPackages;
}
