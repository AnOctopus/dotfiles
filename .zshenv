export PIPENV_VENV_IN_PROJECT=1
export PIPENV_MAX_DEPTH=10
export PIP_IGNORE_INSTALLED=1

export PATH="$PATH:$HOME/.ghcup/bin:$HOME/.config/emacs/bin:$HOME/bin"

eval "$(fasd --init auto)"

#export EDITOR="emacs"
export EDITOR="emacsclient -c"
export ALTERNATE_EDITOR="vim"

export XDG_CONFIG_HOME="$HOME/.config"

export STEAM_FORCE_DESKTOPUI_SCALING=1.5

#source $HOME/.nix-profile/etc/profile.d/nix.sh
