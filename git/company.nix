{ pkgs, ... }:

let
  inherit (pkgs) gctx;
  contents = {
    user.name = gctx.me.realName;
    user.email = "jiyu.zhou@herp.co.jp";
    commit.gpgsign = false;
  };
in
{
  programs.git = {
    settings.credential = {
      "https://github.com/herp-inc-hq".username = "carassius_herpinc";
      "https://github.com/carassius_herpinc".username = "carassius_herpinc";
    };
    includes = [
      {
        condition = "gitdir:~/work/github.com/herp-inc-hq/";
        inherit contents;
      }
      {
        condition = "gitdir:~/work/github.com/carassius_herpinc/";
        inherit contents;
      }
    ];
  };
}
