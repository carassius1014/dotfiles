all:

nixos.rebuild:
	NIXPKGS_ALLOW_UNFREE=1 nixos-rebuild switch --sudo --impure --flake .#${host}

nixos.rebuild.force:
	NIXPKGS_ALLOW_UNFREE=1 nixos-rebuild switch --sudo --install-bootloader --impure --flake .#${host}

heitor.bump-up:
	nix flake update \
		codex \
		home-manager \
		llm-agents \
		nixpkgs \
		nix-colors \
		nix-doom-emacs-unstraightened \
		nur \
		prisma-utils \
		tricorder

miguel.bump-up:
	nix flake update \
		darwin \
		homebrew-cask \
		mac-app-util \
		nix-homebrew \
		nixpkgs-darwin

heitor.rebuild:
	@make host=heitor nixos.rebuild

heitor.rebuild.force:
	@make host=heitor nixos.rebuild.force

hawkwood.rebuild:
	nix run nixpkgs#nixos-rebuild -- switch --flake .#hawkwood --target-host root@hawkwood.local

miguel.rebuild:
	darwin-rebuild switch --flake .#GTPC26001
	rm -f ./result

format:
	git ls-files "*.nix" | xargs nix fmt
	git ls-files "*.el" | xargs ./bin/format-elisp.sh
