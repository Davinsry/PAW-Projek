# Deploy Script
$SERVER_IP = "43.157.207.164"
$USER = "davin"
$REMOTE_DIR = "/home/davin/app"
$KEY_PATH = "" # Optional: Path to private key if not using agent

Write-Host ">>> Building React Frontend..."
cd pawpraktikum1_react_20230140075
$Env:REACT_APP_API_BASE_URL = "http://43.157.207.164"
npm run build
cd ..

Write-Host ">>> Zipping Files..."
# Frontend
Compress-Archive -Path "pawpraktikum1_react_20230140075\build\*" -DestinationPath "frontend.zip" -Force

# Backend (Exclude node_modules)
Get-ChildItem -Path "PAWPraktikum1_Node_20230140075" -Exclude "node_modules", ".env", "uploads" | Compress-Archive -DestinationPath "backend.zip" -Force

Write-Host ">>> Creating Remote Directory..."
ssh $USER@$SERVER_IP "mkdir -p $REMOTE_DIR/frontend $REMOTE_DIR/backend"

Write-Host ">>> Uploading to VPS..."
scp frontend.zip $USER@${SERVER_IP}:$REMOTE_DIR/
scp backend.zip $USER@${SERVER_IP}:$REMOTE_DIR/
scp setup_vps.sh $USER@${SERVER_IP}:$REMOTE_DIR/
scp install_app.sh $USER@${SERVER_IP}:$REMOTE_DIR/

Write-Host ">>> Executing Scripts on VPS..."
Write-Host "NOTE: You might be asked for password multiple times."

ssh $USER@$SERVER_IP "cd $REMOTE_DIR; sed -i 's/\r$//' setup_vps.sh install_app.sh; chmod +x setup_vps.sh install_app.sh; bash install_app.sh"

Write-Host ">>> Deployment Script Finished!"
Write-Host "Create Nginx config on VPS manually if not done:"
Write-Host "sudo nano /etc/nginx/sites-available/default"
