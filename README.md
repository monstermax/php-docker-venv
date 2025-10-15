
# PHP Docker Venv

A tiny self-extracting installer that bootstraps a Docker-based “venv-like” environment for PHP projects. It drops minimal files in your repo and lets you keep all configuration in `.envrc`. No npm required.

## What it installs

* `.envrc` (project entrypoint; enable with `direnv allow`)

> The release artifact is a single shell script: `php-venv-installer.sh`. Your build step creates it from the `template/` payload.&#x20;

## How does it work?
1. The $HOME/.php-docker-venv/venv_lib/bin folder is added to the $PATH
2. The $HOME/.php-docker-venv/venv_lib/bin folder contains scripts that associate the main PHP executables with a Docker container (php, composer).

The Docker container is based on the official PHP Docker images.

## Requirements

* Linux/macOS shell with `bash`, `tar`, `gzip`, `curl`
* Docker (or Podman, if you adapt your own scripts)
* [direnv](https://direnv.net) (to auto-load `.envrc`)



## direnv Install

```bash
apt install direnv
```

Add this at the end of ~/.bashrc
```bash
# direnv autoload
eval "$(direnv hook bash)"

# update PATH
PATH=$PATH:$HOME/.local/bin

```


## Install from sources (Recommanded)

```bash
cd /tmp

git clone https://github.com/monstermax/php-docker-venv
cd php-docker-venv

# This creates `dist/php-venv-installer.sh` by concatenating the installer stub with a tar.gz payload from the `template/` directory.
./build_installer.sh

# Then, install it into $HOME/.php-docker-venv
./dist/php-venv-installer.sh
```



## Install from dist (Quick but Not recommanded)

```bash
wget https://github.com/monstermax/php-docker-venv/raw/refs/heads/master/dist/php-venv-installer.sh
bash php-venv-installer.sh
```


## Activate a new venv

```bash
cd /path/to/your-project

php-venv
```



## Notes

* The installer prompts for a **target directory** if not passed as `$1`; it errors out if the directory doesn’t exist (no automatic creation).
* Designed to be minimal, idempotent, and easy to version alongside your projects.


## Usage

Once installed and `direnv` is allowed in the project folder:

* configure everything in `.envrc`,
* open a new shell in the project directory,
* use your regular commands (`php`, `composer`, etc.)—they’ll run inside the sandbox if your wrappers/runner do so.


## Configuration

Put all project-specific settings in `.envrc` (kept in the repo).

```


## Update

Re-run a newer installer.


## Uninstall from your project

Remove the `.envrc`. If you committed them, remove from VCS too.


## Uninstall globally

Remove the files/folders into `$HOME/.php-docker-venv`



## Claude code fix

```
#!/bin/bash

export VENV_CONTAINER=venv_paradex_bot_01_c1a7

$HOME/.php-docker-venv/venv_lib/bin/claude "$@"

# Save this into /tmp/claude
```
