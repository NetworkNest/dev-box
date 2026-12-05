FROM alpine:latest

RUN apk add -- no-cache \
    git \
    vim \
    tmux \
    ca-certificates \
    openssh-client

WORKDIR /dev-box
