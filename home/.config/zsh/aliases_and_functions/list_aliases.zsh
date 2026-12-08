##################################################################
# Aliases for eza

# Directory listing with icons, directories first
alias ls='eza --icons --group-directories-first'

# Directory-only listing with icons
# note to self: lsdirs because if i want to also play with "lsd" (ls/eza like command),
    # "lsd" for the name here presents a problem
alias lsdirs='eza --icons --group-directories-first -D'
alias directory='eza --icons --group-directories-first -D'


# Detailed long listing with git info
alias lslong='eza -lbGHF --group-directories-first --git'

# All files, detailed, with color scale and git info
alias lsall='eza -lbhHUuSa --group-directories-first --git --color-scale'
# All files, detailed, with extended attributes
alias lsall_ext='eza -lbhHUuSa@ --group-directories-first --git --color-scale'

# Tree view with icons
alias lst='eza -lT --group-directories-first --icons'
# Tree view, directories only, with icons
alias lstd='eza -lDT --group-directories-first --icons'

## Short listing, minimal columns, with icons
alias lsmin='eza -l --icons --no-permissions --no-filesize --no-time --no-user'
# Tree view, minimal columns, with icons
alias lsmint='eza -lT --icons --no-permissions --no-filesize --no-time --no-user'
