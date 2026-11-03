{ pkgs, ... }:

let
  # Release binaries are statically linked, so no patchelf needed.
  fromRelease =
    name: version: hash:
    pkgs.runCommand "${name}-${version}" {
      src = pkgs.fetchurl {
        url = "https://github.com/tweag/tricorder/releases/download/${name}-${version}/${name}_x86_64-linux.gz";
        inherit hash;
      };
    } "mkdir -p $out/bin && gunzip -c $src > $out/bin/${name} && chmod +x $out/bin/${name}";
in
{
  home.packages = [
    (fromRelease "tricorder" "1.0.0.0" "sha256-J3cRsCSvZOP8zddOepSrCPClKtGWbm06dmEpVeJXu1k=")
    (fromRelease "tricorder-mcp" "1.0.0.1" "sha256-zJ/anjxwr8JOC+3gV7QS4ldCk7L7/Y8gqJoPJE8vHX8=")
  ];
}
