# Update and upgrade system
sudo apt update && sudo apt full-upgrade -y
sudo reboot

# Install essential packages
sudo apt update && sudo apt install -y ca-certificates curl gnupg git nano

# Install docker
curl -fsSL https://get.docker.com | sudo sh

# Add user to docker group
sudo usermod -aG docker $USER
newgrp docker

# Install docker-compose¨
sudo apt-get install -y docker-compose-plugin

#Verify installations
docker --version
docker compose version
docker run --rm hello-world

### Home Assistant Setup
# Setup hass
sudo mkdir -p /opt/homeassistant/config
sudo chown $USER:$USER /opt/homeassistant

# Make docker-compose file
cd /opt/homeassistant
nano docker-compose.yml
# Paste yml

# Start hass
docker compose up -d
docker logs -f homeassistant
# Opens on http://YOUR_IP:8123


### Cloudflared Setup
sudoo mkdir -p /opt/cloudflared
sudo chown $USER:$USER /opt/cloudflared

# Generate cert.pem from cloudflare dashboard and place in /opt/cloudflared
docker run --rm -it \
  -v /opt/cloudflared:/home/nonroot/.cloudflared \
  cloudflare/cloudflared:latest tunnel login
# Check that cert.pem is created in /opt/cloudflared

# Make config.yml
nano /opt/cloudflared/config.yml
# Paste config

# Create tunnel
docker run --rm -it \
  -v /opt/cloudflared:/home/nonroot/.cloudflared \
  cloudflare/cloudflared:latest tunnel route dns hass-tunnel hass.dittdomene.no
# Note the tunnel ID

# Make docker-compose file
nano /opt/cloudflared/docker-compose.yml
# Paste yml

# Start cloudflared
cd /opt/cloudflared
docker compose up -d
docker logs -f cloudflared
# Check that tunnel is working