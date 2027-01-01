#!/usr/bin/env bash

# set dir and count img files
wallpaper_dir="$HOME/.dotfiles/hypr/Wallpapers/"
num_files=$(awk -F"\0" '{print NF-1}' < <(find "$wallpaper_dir" -maxdepth 1 -type f -print0))

# generate random number using img file count
random_num=$((RANDOM % num_files + 1))
img="$wallpaper_dir$random_num.png"

# get color scheme for new wallpaper (renders ~/.config/wal/templates/colors-hyprland.lua -> ~/.cache/wal/colors-hyprland.lua)
wal -i "$img" -q

# ensure daemon is running and set new wallpaper
pgrep -x awww-daemon >/dev/null || awww-daemon &
awww img "$img"

# reload hyprland so active border/shadow colors update immediately
hyprctl reload
