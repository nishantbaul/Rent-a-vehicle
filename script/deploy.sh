set -e

echo "Deploying Rent-a-Ride..."

docker compose pull

docker compose up -d

docker image prune -f

echo "Deployment completed!"