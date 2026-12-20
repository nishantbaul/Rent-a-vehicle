BACKEND_URL="http://localhost:5000"
FRONTEND_URL="http://localhost"

echo "Checking backend..."

if curl -fsS "$BACKEND_URL" >/dev/null; then
    echo "Backend is running"
else
    echo "Backend is not responding"
fi

echo "Checking frontend..."

if curl -fsS "$FRONTEND_URL" >/dev/null; then
    echo "Frontend is running"
else
    echo "Frontend is not responding"
fi

echo "Checking Docker..."

docker ps