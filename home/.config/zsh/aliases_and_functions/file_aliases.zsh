alias fileb="file --brief"
alias filemt="file --brief --mime-type"

file_details() {
    fileb "$1"
    file -ib "$1"
    filemt "$1"
}

# for files command
alias file_mt="file --mime-type"
alias file_short="file -b"
alias file_mts="file --mime-type -b"
