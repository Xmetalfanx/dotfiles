function load_bash_history_configs() {
  echo -e "\nLoading bash history related config"
  # prompt history related
  # load_configs "Atuin" "atuin" "root"
  load_configs "Atuin" "atuin"
  # load_configs "Suvadu" "suvadu"

}

function loading_bash_customization_configs() {
  # customize prompt
  echo -e "\nLoading configs that customize the prompt"
  # load_configs "Oh My Posh" "ohmyposh"
  load_configs "Starship" "starship"
}

function loading_various_configs() {
  echo -e "\nLoading loading other configs"

  # load_configs "Pyenv" "pyenv"
  load_configs "Fix for bat command problem," "bat_problem_fix"
}

# package manager/dev related
function loading_pm_or_dev_configs() {
  echo -e "Loading Package Manager related configs"

  # load_configs "Homebrew" "homebrew" "home"
  load_configs "Homebrew" "homebrew"

  # note: this is not 100% needed for nix to work, it seems
  # nix.configs
  load_configs "Nix Package Manager" "nix"
  load_configs "Zap zsh Plugin Manager configs" "zap" "home"

  echo -e "Loading dev related config files"
  load_configs "PNPM" "pnpm"
  load_configs "Vite" "vite"
}


. $HOME/dotfiles/home/.zsh_dotfiles_configs

declare_variables

echo -e "\nLoading Aliases"
load_alias_file "$main_zsh_aliases_file"

export TERM=xterm-256color

echo -e "\nLoading Custom Config files"

load_bash_history_configs

loading_various_configs

# load_configs "Halloy" "halloy"

load_configs "Intelli-shell" "intelli_shell"

load_configs "Zoxide" "zoxide"



loading_pm_or_dev_configs

loading_bash_customization_configs

##################################################################
