# dev-box

A lightweight containerized environment built for testing `vim` and `tmux` workflows, keybindings, and shell scripts.

## Overview

`dev-box` provides a clean, isolated sandbox based on Alpine Linux so you can experiment with editor configurations, terminal multiplexers, and shell utilities without modifying your host system.

### Included Tools

- **Alpine Linux** base image for a small footprint and fast builds
- **`vim`** for testing editor configurations, plugins, and macros
- **`tmux`** for testing sessions, panes, windows, and keybindings
- **`git`** for version control workflows
- **`openssh-client` & `ca-certificates`** for SSH client and TLS certificate support

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) with Docker Compose (`docker compose`)
- Git (optional, for cloning and pulling updates)

## Getting Started

### 1. Clone the Repository

```bash
git clone [https://github.com/NetworkNest/dev-box.git](https://github.com/NetworkNest/dev-box.git)
cd dev-box
