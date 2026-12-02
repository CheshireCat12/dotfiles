#!/usr/bin/env bash
# Install Docker (Fedora's moby-engine + compose), start it at boot, and let
# the current user run docker without sudo.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

info "Installing Docker..."
sudo dnf install -y moby-engine docker-compose

info "Enabling the docker service..."
sudo systemctl enable --now docker

# Membership in the docker group is root-equivalent; it takes effect after
# logging out and back in.
if id -nG "$USER" | tr ' ' '\n' | grep -qx docker; then
    info "$USER is already in the docker group."
else
    info "Adding $USER to the docker group..."
    sudo usermod -aG docker "$USER"
fi
