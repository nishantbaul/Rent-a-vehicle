set -e

sudo apt update

sudo apt install -y \
  git \
  curl \
  nginx \
  docker.io

sudo systemctl enable docker

sudo systemctl start docker

echo "Dependencies installed successfully!"