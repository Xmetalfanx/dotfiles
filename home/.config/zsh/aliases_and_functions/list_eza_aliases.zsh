#################################################################
# bash variables to use

# -lbHF
# -lbHhUuSa

# -l: long list
# -b: show file sizes with binary prefixes
# -T, --tree: recurse into directories as a tree

# -H, --links: list each file's number of hard links
# -F, --classify [<WHEN>]: display type indicator by file names [possible values: always, auto, never]

# -g: list each file's group
# -G: display entry as a grid (note: DEFAULT)
# -U, --created:  show the created timestamp field (replace default field, combinable)

# -h, --header:  add a header row to each column
# -S, --blocksize: list size of allocated file system blocks
# -@, --extended: list each file’s extended attributes and sizes


# --color-scale [<FIELDS>...]  highlight value of FIELDS distinctly [possible values: all, age, size]


dirs_first="--group-directories-first"
only_directories="-D"

# idea to slim down columns in list/(?)tree mode
slim_tree="--no-permissions --no-filesize --no-time --no-user"
cs="--color-scale"


eza_common_args="$dirs_first --icons -h"
eza_more_args="$eza_common_args -lbH"
eza_list_tree="$eza_common_args -lT"

# end of bash variables
#################################################################


#################################################################
# Aliases for eza

# Listing with icons, directories first
alias ls="eza $eza_common_args"

# Directory-only listing with icons
alias ls-dirs="eza $eza_common_args -D"

# Detailed long listing with git info
alias ls-long="eza -lbH $dirs_first --git"

# All files, detailed, with color scale and git info
alias ls-all="eza $eza_more_args -a --git $cs"

# All files, detailed, with extended attributes
alias ls-all_ext="eza $eza_more_args -a@ --git $cs"

# Tree view with icons
alias ls-t="eza $list_tree"
# Tree view, directories only, with icons
alias ls-td="eza $list_tree -D"

## Short listing, minimal columns, with icons
alias ls-min="eza $slim_tree -l --icons"
# Tree view, minimal columns, with icons
alias ls-min-tree="eza $list_tree --icons"
