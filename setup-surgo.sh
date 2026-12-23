#!/usr/bin/env bash
set -e

# Just stow stuff
targets=(
    bash
    git
    kde
    kitty
    vim
    tmux
    fish
    yay
    surgo
    racket
)
for target in "${targets[@]}"; do
    stow "$target"
done
