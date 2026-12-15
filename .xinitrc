#!/bin/zsh

xrandr --auto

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

if [ -f "$usermodmap" ]; then
    xmodmap "$usermodmap"
fi


export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
fcitx5 -d

# remove the beep
xset -b

redshift -b 1:.7 -l 37.87:-122.27 &

# tap capslock to press escape
killall xcape
xcape -t 200 -e 'Control_L=Escape'

# window manager
exec i3
