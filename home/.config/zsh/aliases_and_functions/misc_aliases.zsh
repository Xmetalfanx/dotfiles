




# abogen
alias abogen="pyenv activate abogen-env && abogen-cli"

# Upgrade Astro
alias astro_upgrade="yarn dlx @astrojs/upgrade"

# to fix vscode freezing
alias fixcode="sudo pkill -9 code && sudo pkill -9 gnome-keyring && code"


###############################################################################
# Other aliases

alias grep="grep --color=auto"
alias pkill9="sudo pkill -9"
alias kill9="sudo kill -9"
alias mkdir="mkdir -pv"

alias zshreset="source ~/.zshrc"

# for Fuzzy Find
alias fp='fzf --layout reverse --preview "bat --color=always {}"'
alias fzf='fzf --layout reverse'

# for files command
alias file_mt="file --mime-type"
alias file_short="file -b"
alias file_mts="file --mime-type -b"

##############################################
# misc function
user_prompt() {
  read -r -p "Press [Enter] to continue "
}

alias weather="curl wttr.in"                 # Show local weather

alias omp="oh-my-posh"

alias shf="shfmt -s -ci"
alias shfw="shfmt -s -ci -w"
