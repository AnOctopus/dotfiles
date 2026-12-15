#!/bin/zsh

#xrandr --setprovideroutputsource 0 1
xrandr --output eDP-1 --primary --mode 1920x1200 --auto

# start some nice programs

if [ -d /etc/X11/xinit/xinitrc.d ] ; then
 for f in /etc/X11/xinit/xinitrc.d/?*.sh ; do
  [ -x "$f" ] && . "$f"
 done
 unset f
fi


userresources=$HOME/.Xresources
usermodmap=$HOME/.xmodmap

# merge in defaults and keymaps

if [ -f "$userresources" ]; then
    xrdb -merge "$userresources"
fi

# if [ -f "$usermodmap" ]; then
#     xmodmap "$usermodmap"
# fi
setxkbmap -option ctrl:nocaps


export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
fcitx5 -d

# remove the beep
xset -b

# disable screen sleeping
xset s off
xset -dpms

redshift -b 1:.7 -l 37.87:-122.27 &

# tap capslock to press escape
killall xcape
xcape -t 200 -e 'Control_L=Escape'

emacs --daemon &

# window manager
export XDG_CURRENT_DESKTOP=i3
export XDG_SESSION_TYPE=x11
#exec i3
exec $HOME/.local/bin/i3-dev
