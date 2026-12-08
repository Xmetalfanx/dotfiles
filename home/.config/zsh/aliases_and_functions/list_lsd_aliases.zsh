#################################################################
# bash variables

# -S: sort by size (largest at the top, smallest at the bottom)
# -R: reverse sort (largest at the BOTTOM, smallest at the TOP)

# -l: list mode
# -h: human readable (size formats)
# these are list view but only have selected columns

# group directories first
dirs_first="--group-dirs=first"

# List mode, AND human readable sizes
list_human="-lh"

blocks_name_size="--blocks name,size"

common_args="$dirs_first $list_human $blocks_name_size"

# end bash variables
#################################################################

# normal lsd
alias lsd="lsd $dirs_first"

# lsd tree view
# for now i am not putting a depth limit on this
alias lsdtree="lsd $dirs_first --tree"

# lsd long view
alias lsdall="lsd $dirs_first -a"



alias lsdlist="lsd $common_args"
# same as above but tree view too
# picked 4 levels deep randomly
alias lsdlist_tree="lsd $common_args --tree --depth 4"

# -S: sort by size (largest at the top, smallest at the bottom)
# -R: reverse sort (largest at the BOTTOM, smallest at the TOP)
alias lsdsize="lsd $common_args -S"
alias lsdsize_r="lsd $common_args -S -r"


# this is normal ls, it seems
# the only real use (not sure if "eza" has something like this) is because of "ls" being an alias for "eza"
alias lsdclassic="lsd $dirs_first --classic"

