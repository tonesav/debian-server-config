#!/bin/bash

# 1. STOP AND REMOVE ALL CONTAINERS IN THE STACK
echo "Stopping and removing existing containers..."
docker rm -f ninja-app ninja-worker ninja-db ninja-redis ninja-nginx 2>/dev/null

# 2. ENSURE PERMISSIONS ARE CORRECT (CRITICAL)
echo "Resetting folder permissions for UID 1500..."
sudo chown -R 1500:1500 /home/tony/pods/invoiceninja/app
sudo chmod -R 775 /home/tony/pods/invoiceninja/app/storage /home/tony/pods/invoiceninja/app/bootstrap/cache

# 3. VERIFY EXTERNAL NETWORK
# If this fails, the redeploy will fail.
if ! docker network ls | grep -q "nginx-pihole_default"; then
    echo "ERROR: Network 'nginx-pihole_default' not found. Creating it..."
    docker network create nginx-pihole_default
fi

# 4. DEPLOY THE STACK
echo "Deploying the stack via Docker Compose..."
docker compose up -d

# 5. INITIALIZE THE DATABASE (Wait 10 seconds for DB to start)
echo "Waiting for database to initialize..."
sleep 10
docker exec -it -u www-data ninja-app php artisan migrate --force

# 6. FINAL PERFORMANCE OPTIMIZATION
echo "Caching application configuration..."
docker exec -it ninja-app php artisan optimize

echo "Redeploy Complete! Check https://tonesav.co.uk"
