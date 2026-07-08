mod devcontainers '.recipes/devcontainers.just'
mod template '.recipes/template.just'
mod release '.recipes/release.just'

# List available recipes when no argument is provided
default:
    @just --list --justfile {{justfile()}}

# Setup the development environment. Run once after container creation.
setup:
    # Source local setup script
    [ -f .devcontainer/setup.sh ] && .devcontainer/setup.sh || true
