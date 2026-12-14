{ pkgs, ... }:

let
  inherit (pkgs) gctx;

  ghCredentialHelper = pkgs.writeShellScript "gh-credential-helper" ''
    if [ "$1" != "get" ]; then
      exit 0
    fi

    # credential.<url>.username (see company.nix) arrives as username=
    account="${gctx.me.name}"
    while IFS= read -r line; do
      case "$line" in
        "") break ;;
        username=*) account="''${line#username=}" ;;
      esac
    done

    token=$(${pkgs.gh}/bin/gh auth token --user "$account")
    printf 'username=%s\npassword=%s\n' "$account" "$token"
  '';

in
{
  programs.git = {
    enable = true;
    ignores = [ ".direnv" ];
    settings = {
      user.name = gctx.me.realName;
      user.email = gctx.me.email;
      init.defaultBranch = "master";
      credential."https://github.com" = {
        helper = "!${ghCredentialHelper}";
        useHttpPath = true;
      };
      credential."https://gist.github.com" = {
        helper = "!${ghCredentialHelper}";
      };
    };
  };
}
