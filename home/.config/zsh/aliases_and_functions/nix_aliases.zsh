nix_search() {
    nix search nixpkgs "$1"
}

nix_add() {
    if [[ -z "$1" ]]; then
        echo "Usage: nix_add <package>"
        return 1
    fi

    NIXPKGS_ALLOW_UNFREE=1 nix profile add "nixpkgs#$1" --impure
}

nix_upgrade_package() {
    if [[ -z "$1" ]]; then
        echo "Usage: nix_upgrade_package <package>"
        return 1
    fi

    NIXPKGS_ALLOW_UNFREE=1 nix profile upgrade "$1" --impure
}

nix_upgrade_all() {
    NIXPKGS_ALLOW_UNFREE=1 nix profile upgrade --all --impure
}

nix_remove() {
  if [[ -z "$1" ]]; then
      echo "Usage: nix_remove <package>"
      return 1
  fi

  nix profile remove "$1"
}

nix_list() {
    nix profile list
}
