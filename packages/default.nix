{ pkgs }:

with pkgs;
[
  black
  cachix
  clang-tools
  cloudflared
  dig
  editorconfig-core-c
  fd
  fzf
  gcc
  gnupg
  google-cloud-sdk
  graphviz
  httpie
  just
  lean4
  llm-agents.claude-code
  llm-agents.cursor-agent
  nix-prefetch-git
  nodejs-slim
  p7zip
  poetry
  python3
  python3Packages.grip
  ripgrep
  rlwrap
  saml2aws
  shellcheck
  shfmt
  socat
  taplo
  tree
  treefmt
  unrar
  unzip
  watchexec
  whois
  yq-go
]
++ import ../haskell/packages.nix { inherit pkgs; }
