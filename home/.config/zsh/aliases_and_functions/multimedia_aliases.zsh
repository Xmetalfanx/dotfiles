# Convert all audio/video files in pwd to mp3 at 256kbps
alias tomp3='setopt localoptions null_glob; for f in *.{mp4,mkv,webm,flv,avi,wmv,mov,ogg,wav,flac,aac,m4a,opus}; do [ -e "$f" ] && ffmpeg -i "$f" -vn -ab 256k -ar 44100 -y "${f%.*}.mp3"; done'


function ts2mkv() {
    local input="$1"
    local output="${input%.*}.mkv"

    if [[ ! -f "$input" ]]; then
        printf 'File not found: %s\n' "$input" >&2
        return 1
    fi

    if [[ -e "$output" ]]; then
        printf 'Output already exists: %s\n' "$output" >&2
        return 1
    fi

    ffmpeg -hide_banner -n -i "$input" \
        -map '0:v?' -map '0:a?' -map '0:s?' \
        -c copy "$output"
}
