
# ---------------------------------------------
# Nix Garbage Collection / Cleanup
# ---------------------------------------------

# SAFE GC:
# Remove unreachable objects from the Nix store.
# Does NOT remove existing profile generations.
# Previously installed versions remain available for rollback.
nix_cleanup() {
	nix-store --gc
}

# GC PREVIEW:
# Show unreachable store paths that are eligible for removal.
# Does NOT delete anything.
nix_gc_preview() {
	nix-store --gc --print-dead
}

# GC WITH AGE LIMIT:
# Delete profile generations older than 30 days, then run GC.
# Keeps the current generation and newer generations.
# Older generations can no longer be used for rollback.
nix_gc_aged() {
	nix-collect-garbage --delete-older-than 30d
}

# GC AGGRESSIVE:
# Delete ALL old generations across discovered profiles.
# Then collect unreachable store objects.
# WARNING: Old profile generations cannot be restored or rolled back to.

# GC AGGRESSIVE:
# Delete ALL old generations across discovered profiles.
# Then collect unreachable store objects.
# WARNING: Old profile generations cannot be used for rollback.
# Requires explicit confirmation before proceeding.
nix_gc_aggressive() {
	echo "WARNING: This is an aggressive Nix cleanup!"
	echo
	echo "This will:"
	echo "  - Delete ALL old profile generations."
	echo "  - Remove store objects no longer referenced."
	echo "  - Remove your ability to roll back to deleted generations."
	echo
	read -r -p "Are you sure you want to continue? (y/N): " answer

	case "$answer" in
		[yY]|[yY][eE][sS])
			nix-collect-garbage -d
			;;
		*)
			echo "Nix cleanup cancelled."
			;;
	esac
}
