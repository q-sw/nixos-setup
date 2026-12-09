.DEFAULT_GOAL := help

HOST ?= thinkpad

.PHONY: help
help: ## Afficher l'aide
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

.PHONY: switch
switch: ## Rebuild et activer la configuration NixOS
	sudo nixos-rebuild switch --flake .#$(HOST)

.PHONY: test
test: ## Tester la configuration sans l'ajouter au boot
	sudo nixos-rebuild test --flake .#$(HOST)

.PHONY: boot
boot: ## Compiler et ajouter au boot sans activer immédiatement
	sudo nixos-rebuild boot --flake .#$(HOST)

.PHONY: check
check: ## Vérifier la validité statique du flake sans build
	nix flake check --no-build

.PHONY: vm
vm: ## Compiler la machine virtuelle QEMU de test
	nix build .#nixosConfigurations.$(HOST).config.system.build.vm

.PHONY: vm-clean
vm-clean: ## Supprimer l'image disque de la VM QEMU
	rm -f $(HOST).qcow2

.PHONY: vm-run
vm-run: vm ## Compiler et exécuter la VM QEMU de test (avec disque frais à jour)
	rm -f $(HOST).qcow2
	./result/bin/run-$(HOST)-vm

.PHONY: image-qcow2
image-qcow2: ## Générer une image disque .qcow2 autonome exportable (result-qcow2/)
	nix build .#qcow2 -o result-qcow2

.PHONY: image-iso
image-iso: ## Générer une image .iso Live USB exportable (result-iso/)
	nix build .#iso -o result-iso

.PHONY: update
update: ## Mettre à jour les dépendances du flake (flake.lock)
	nix flake update

.PHONY: fmt
fmt: ## Formater le code Nix du dépôt
	nix fmt || nixpkgs-fmt .

.PHONY: gc
gc: ## Nettoyer les générations obsolètes et le Nix store
	sudo nix-collect-garbage -d
	nix-collect-garbage -d
