# format with shfmt with simplify code and case-indent flags, then check
# with the style check... the style checker should be in the pwd as
# where this is run, for now

function script_format_and_check() {
  echo -e "Formatting ${@} with shfmt"
  shfw "${@}"

  # echo -e "checking ${@}"
  ./style-checker "${@}"
}

alias shf="shfmt -s -ci"
alias shfw="shfmt -s -ci -w"
