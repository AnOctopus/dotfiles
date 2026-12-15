alias l='ls -AB --color=auto'
alias ll='ls -ghAB --time-style=long-iso --color=auto'
alias wcr='find . -type f ! -regex ".*/\.git.*" | xargs wc'
alias gitwcr='git ls-files | xargs wc'
alias backup='/usr/bin/vendor_perl/rename -v "s/$/.backup/"'
alias restore='/usr/bin/vendor_perl/rename -v "s/.backup$//"'

alias ...=../..
alias ....=../../..
alias .....=../../../..
alias ......=../../../../..

alias t="time"

alias ssh="TERM=xterm-256color ssh"

alias which="which -a"
alias envs="env | sort"
alias dus="du -d 1 -h -a 2>/dev/null | sort -h"
# alias upgrade="s nix-channel --update && s nix-env -u && pikaur -Syu"
alias update="pikaur -Syu"

alias e="emacsclient -c -n"
alias E="SUDO_EDITOR=\"emacsclient -a emacs\" sudoedit"
alias s="sudo"

alias d="docker"
alias dc="docker-compose"
dclean () {
    docker rmi $(docker images -q -f dangling=true)
    docker rm $(docker ps -a -q)
}

alias activate="source .venv/bin/activate"
alias cvenv='deactivate; rm -r .venv; pyenv exec python -m venv .venv; activate'
alias debug='python -m debugpy --listen 5678 --wait-for-client --log-to log/ .venv/bin/streamlit run'
