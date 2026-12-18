# New machine setup

A checklist for setting up Arch with these dotfiles, by hand or with an AI
agent. It sets up an i3 session on X11, started with `startx`.

**Rules for whoever runs it**

- Never delete or overwrite anything in `~`. Move it to a backup folder first.
- Ask when a conflict isn't clear-cut.
- Do the linking from a plain TTY, before starting X or any desktop app, so
  nothing is writing to `~/.config` while it moves.

## 1. Packages

From the official repos:

```
sudo pacman -S --needed base-devel git zsh vim emacs htop fasd curl psmisc \
  xorg-server xorg-xinit xorg-xrandr xorg-setxkbmap xorg-xset xorg-xrdb \
  i3-wm i3status dmenu snixembed rxvt-unicode adobe-source-code-pro-fonts \
  ttf-nerd-fonts-symbols \
  fcitx5 fcitx5-mozc fcitx5-gtk fcitx5-qt fcitx5-configtool \
  xcape redshift brightnessctl maim xclip network-manager-applet ripgrep fd \
  pipewire pipewire-pulse wireplumber xdg-desktop-portal-gtk \
  firefox-developer-edition meson ninja
```

From the AUR: `pikaur` (build it first with `makepkg -si`), then `antigen`,
`dmenu-frecency-git` and `ferdium`.

- `i3-wm` is needed even though X runs a custom i3 build: it provides
  `i3-sensible-terminal` and the libraries the build uses.
- `.zshenv` runs `fasd` and `.zshrc` sources `antigen`, so install both before
  switching the login shell with `chsh -s /bin/zsh`.

## 2. Link the dotfiles

Clone this repo to `~/dotfiles`. Then, for each tracked top-level item except
the ones below, create a relative link in `~`, such as
`~/.zshrc -> dotfiles/.zshrc`.

Don't link `.git`, `.gitignore`, `.claude` or `SETUP.md`.

- Already the right link: leave it alone.
- Anything else in the way: move it to `~/dotfiles-backup-<date>/`, then link.

`~/.config` becomes one link to the whole `.config` folder here. If it already
exists, move it to the backup, link, then copy back the app folders that are
still wanted. Don't let that replace files tracked in this repo.

`.gitignore` ignores everything in `.config` except an allowlist, because it
fills up with logins and app data. To track another config, add a `!` line.
Never force-add ignored files.

## 3. Other repos

| Clone | To |
|---|---|
| `git@github.com:AnOctopus/i3-no-unmap.git` (branch `next`) | `~/i3-no-unmap` |
| `git@github.com:AnOctopus/personal-binaries.git` | `~/bin` |
| `git@github.com:AnOctopus/.doom.d.git` | `~/.doom.d` |
| `https://github.com/doomemacs/core` | `~/.config/emacs` |

Clone Doom with `--recurse-submodules`: its modules are in a submodule. Then
run `doom install` (`.zshenv` puts `~/.config/emacs/bin` on `PATH`). After
`git pull` in `~/.config/emacs` or an Emacs upgrade, run `doom sync -u`.

## 4. Custom i3

`.xinitrc` ends by running `~/.local/bin/i3-dev`. Without it, X exits
straight away.

Build i3:

```
cd ~/i3-no-unmap && meson setup build && ninja -C build
```

Create `~/.local/bin/i3-dev` and make it executable:

```
#!/bin/sh
export PATH="$HOME/i3-no-unmap/build:$PATH"
exec "$HOME/i3-no-unmap/build/i3" "$@"
```

To use the packaged i3 instead, swap the last line of `.xinitrc` for the
commented-out `exec i3`.

## 5. Settings stored outside the repo

Dark mode. Apps follow it, and Claude desktop needs it to pick a tray icon
that shows up on the black bar:

```
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
```

Caps Lock as Ctrl. `setxkbmap` in `.xinitrc` only reaches keyboards that are
already connected. X sets a keyboard up again when it is replugged, and
whenever a package update reloads udev, so the option has to be in the X
config too. It takes effect at the next `startx`:

```
sudo localectl --no-convert set-x11-keymap us pc105 colemak ctrl:nocaps
```

## 6. Adjust for the hardware

- `.xinitrc` sets the display `eDP-1` to 1920x1200. Check the name and mode
  with `xrandr`.
- `~/bin/screen-autoconf` arranges the monitors as they are plugged in. The
  laptop screen's name and the expected resolutions are at the top of it.

## 7. Check

- `i3 -C -c ~/.i3/config` reports no errors.
- Every link in `~` that points into `dotfiles` resolves.
- `git -C ~/dotfiles status` is clean.
- After `startx`: the bar shows tray icons, Caps Lock acts as Ctrl when held
  and Escape when tapped, and fcitx5 can switch to Mozc.
- `pactl info` names PipeWire as the server.
