#!/bin/bash
set -e

# Define directories
REMOTE_DIR="/home/davin/app"

echo "--- Setting up Backend ---"
cd $REMOTE_DIR

# Check if backend.zip exists
if [ ! -f backend.zip ]; then
    echo "Error: backend.zip not found!"
    exit 1
fi

unzip -o backend.zip -d backend
cd backend

# Install dependencies
if ! command -v npm &> /dev/null; then
    echo "npm could not be found, attempting to source bashrc or install..."
    # Attempt to load nvm if it was just installed
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
fi

npm install

# Create .env if not exists
if [ ! -f .env ]; then
    echo 'Creating default .env...'
    echo 'PORT=3001' > .env
    echo 'JWT_SECRET=rahasia_negara' >> .env
    echo 'DATABASE_URL=mysql://root:password@localhost/praktikum_075_db' >> .env
    echo 'NODE_ENV=production' >> .env
fi

# Start/Restart with PM2
pm2 restart backend || pm2 start server.js --name backend

cd ..

echo "--- Setting up Frontend ---"
unzip -o frontend.zip -d frontend

echo "--- Deployment Finished ---"
