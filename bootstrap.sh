#!/usr/bin/env bash

set -euo pipefail

sudo apt-get update && DEBIAN_FRONTEND=noninteractive sudo apt-get install -y \
            make \
            gcc \
            clang \
            git \
            pkg-config \
            autoconf \
            automake \
            gettext \
            libtool \
            libev-dev \
            libpcre3-dev \
            libudns-dev \
            debhelper \
            dh-autoreconf \
            dpkg-dev \
            procps \
            cmake \
            libclang-dev \
            libelf-dev \
            llvm-dev \
            flex \
            bison \
            libpcap-dev \
            python3 \
            python3-dev \
            python3-setuptools \
            python3-virtualenv \
            python3-venv \
            python3-pip \
            libdw1

# Set some default network buffer values
sudo sysctl -w net.core.rmem_default=134217728
sudo sysctl -w net.core.rmem_max=268435456
sudo sysctl -w net.core.wmem_default=134217728
sudo sysctl -w net.core.wmem_max=268435456
sudo sysctl -w net.ipv4.tcp_rmem="134217728 134217728 134217728"
sudo sysctl -w net.ipv4.tcp_wmem="134217728 134217728 134217728"
sudo sysctl -w net.ipv4.tcp_mem="134217728 134217728 134217728"
sudo sysctl -w net.ipv4.udp_mem="134217728 134217728 134217728"
sudo sysctl -w net.ipv4.udp_rmem_min=134217728
sudo sysctl -w net.ipv4.udp_wmem_min=134217728

# Update pahole
DEBIAN_FRONTEND=noninteractive sudo apt-get install -y dwarves

# Install docker
DEBIAN_FRONTEND=noninteractive sudo apt-get install -y ca-certificates curl gnupg lsb-release
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/debian \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
DEBIAN_FRONTEND=noninteractive sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
sudo groupadd -f docker
sudo usermod -aG docker "$USER"
