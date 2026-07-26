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
  && rustup target add \
    x86_64-pc-windows-gnu \
    x86_64-apple-darwin \
    aarch64-apple-darwin \
    x86_64-unknown-linux-gnu \
  && cargo install cross --git https://github.com/cross-rs/cross \
  && cargo install tauri-cli \
