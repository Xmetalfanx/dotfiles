# ---------------------------------------------
# Nix Profile History
# ---------------------------------------------

# WIPE PROFILE HISTORY:
# Remove ALL non-current versions of the default Nix profile.
# WARNING: Profile rollbacks to those versions become impossible.
nix_wipe_history1() {
	nix profile wipe-history
}

# PROFILE HISTORY PREVIEW:
# Show what would be removed without actually deleting anything.
nix_wipe_history_preview() {
	nix profile wipe-history --dry-run
}

# PROFILE HISTORY (30 DAYS):
# Remove non-current profile versions older than 30 days.
# Retains newer versions and the current version.
nix_wipe_history_aged() {
	nix profile wipe-history --older-than 30d
}
