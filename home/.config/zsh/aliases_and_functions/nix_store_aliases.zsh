# ---------------------------------------------
# Nix Store Maintenance
# ---------------------------------------------

# STORE OPTIMIZATION:
# Deduplicate identical files in the Nix store using hard links.
# Does NOT remove packages or profile generations.
nix_store_optimize() {
	nix-store --optimise
}
