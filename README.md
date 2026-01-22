# Bash to Rush

## install Rush script in Alpine

Method 1: Using apk (Recommended for general Alpine use)
This method installs the stable version of the Rust toolchain available in the Alpine package repositories, including rustc and the Cargo packag

Update the package list:


    apk update

Install build dependencies: Rust requires a C compiler and other development tools. Install gcc, musl-dev, and curl.


    apk add gcc musl-dev curl

Install Rust and Cargo:


    apk add rust cargo

Verify the installation:


    rustc --version
    cargo --version

install rust-script

apk add --no-cache rust-script --repository=http://dl-cdn.alpinelinux.org/alpine/edge/testing/


## Video

https://www.youtube.com/watch?v=8QjkMjIq9PM

## Blog

https://atareao.es/podcast/migra-de-bash-a-rust-procesa-millones-de-lineas-en-segundos/
