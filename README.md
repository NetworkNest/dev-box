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

```

### 2. Build and Start the Container

```bash
docker compose up -d --build

```

Verify that the container is running:

```bash
docker compose ps

```

### 3. Attach a Shell and Test `vim` / `tmux`

Open an interactive shell inside the running container:

```bash
docker exec -it dev-box /bin/sh

```

Inside `/dev-box`, you can start a `tmux` session or test `vim` configurations:

```bash
tmux new -s sandbox
vim test.sh

```

### 4. Stop and Clean Up

Stop and remove the container when you are finished:

```bash
docker compose down

```

## Customization

* **Persistent files:** Adjust the `volumes` section in `docker-compose.yml` to map a local directory if you want scripts or configs to persist across container recreation.
* **Extra packages:** Add or remove packages in the `Dockerfile` `apk add` step and rebuild with `docker compose up -d --build`.

## Contributing

Issues, suggestions, and pull requests are welcome for improving container reliability, documentation, or `vim` and `tmux` testing workflows.
