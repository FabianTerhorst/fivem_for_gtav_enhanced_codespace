#!/bin/bash

sudo apt-get update && sudo apt-get upgrade -y

sudo apt-get install -y curl unzip screen lib32gcc-s1

mkdir -p ~/fivem-server
cd ~/fivem-server

curl -O https://downloads.cfx-services.net/prod/019fb938-e826-712f-8dec-71f3a32728bc/cfx-server_linux_x64.tar.xz
tar -xvf cfx-server_linux_x64.tar.xz
rm cfx-server_linux_x64.tar.xz

chmod +x run.sh

cat <<EOL > server.cfg
sv_hostname "dev container"
rcon_password "test"
endpoint_add_tcp "0.0.0.0:30120"
endpoint_add_udp "0.0.0.0:30120"
start chat
sv_maxclients 8
EOL