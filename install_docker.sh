#!/bin/bash

# Ensure the script is run as root
if [ "$EUID" -ne 0 ]; then
  echo "Please run this script as root or with sudo."
  exit 1
fi

echo "Updating package list and upgrading system..."
apt-get update
apt-get upgrade -y

echo "Installing prerequisites..."
apt-get install -y ca-certificates curl gnupg

echo "Adding Docker's official GPG key..."
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

echo "Setting up the Docker repository..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "Updating package list again..."
apt-get update

echo "Installing Docker Engine and Docker Compose..."
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "Enabling and starting Docker service..."
systemctl enable docker
systemctl start docker

echo "----------------------------------------"
echo "Installation complete!"
echo "----------------------------------------"
docker --version
docker compose version

echo "----------------------------------------"
echo "NOTE: To run Docker without sudo, run this command exactly as your regular user:"
echo "sudo usermod -aG docker \$USER"
echo "Then log out and log back in, or run 'newgrp docker'."
