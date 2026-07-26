FROM docker.io/catthehacker/ubuntu:act-latest

ENV PATH="/root/.cargo/bin:$PATH"

RUN \
  apt -qq update \
  && apt install -y \
    build-essential \
    nodejs \
    rustup \
    podman \
    nsis \
    file \
  && corepack enable \
  && rustup default stable \
  && cargo install cross --git https://github.com/cross-rs/cross \
  && cargo install tauri-cli
