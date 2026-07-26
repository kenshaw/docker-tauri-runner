#!/bin/bash

# sudo loginctl enable-linger $USER
# systemctl enable --now --user tauri-runner-image.timer

SRC=$(realpath $(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd))

set -e

(set -x;
  mkdir -p $HOME/.config/systemd/user
  cp $SRC/tauri-runner-image.{service,timer} $HOME/.config/systemd/user
  systemctl daemon-reload --user
)
