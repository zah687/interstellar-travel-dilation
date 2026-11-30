
# Smoke/integration test that checks if all parts of the web app talk to each other properly

# Exit immediately if any command fails or a pipeline errors
set -euo pipefail

PORT=8000
BASE_URL="http://127.0.0.1:${PORT}"

# Build the Docker image that server.py uses for calculations
echo "Building Docker image travel:1.0..."
docker build -t travel:1.0 .

# Start server.py in the background
echo "Starting server.py on port ${PORT}..."
python3 server.py > /tmp/travel_server.log 2>&1 &
SERVER_PID=$!

# Ensure the background server is stopped when the script exits (success or failure)
cleanup() {
    echo "Stopping test server (PID ${SERVER_PID})..."
    kill "${SERVER_PID}" 2>/dev/null || true
    wait "${SERVER_PID}" 2>/dev/null || true
    rm -f /tmp/travel_server.log
}
trap cleanup EXIT

# Wait until port 8000 is accepting connections
for _ in $(seq 1 20); do
    if curl -sf "${BASE_URL}/" > /dev/null; then
        break
    fi
    sleep 0.5
done

echo "Testing GET / (HTML page)..."
HTML_OUT=$(curl -sS -w "\n%{http_code}" "${BASE_URL}/")
HTML_CODE=$(echo "$HTML_OUT" | tail -n1)
test "$HTML_CODE" = "200"
echo "$HTML_OUT" | grep -qi "<html"

echo "Testing GET /calculate with valid inputs (destination=1, speed=50)..."
VALID_JSON=$(curl -sf "${BASE_URL}/calculate?destination=1&speed=50")
echo "Response: $VALID_JSON"
echo "$VALID_JSON" | grep -q '"ok": true'

echo "Testing GET /calculate with invalid speed (speed=150)..."
INVALID_JSON=$(curl -sf "${BASE_URL}/calculate?destination=1&speed=150")
echo "Response: $INVALID_JSON"
echo "$INVALID_JSON" | grep -q '"ok": false'

echo "Testing GET /metrics..."
METRICS_OUT=$(curl -sf "${BASE_URL}/metrics")
echo "$METRICS_OUT" | grep -q "travel_calculations_total"

echo "All tests passed!"
