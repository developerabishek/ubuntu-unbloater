sudo apt update 
sudo apt upgrade 

sudo apt install git -y

gsettings set org.gnome.desktop.interface enable-animations false
gsettings set org.gnome.shell.extensions.ding show-home false

sudo apt install curl -y

sudo apt autoremove

sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg

echo "deb [signed-by=/usr/share/keyrings/brave-browser-archive-keyring.gpg] https://brave-browser-apt-release.s3.brave.com/ stable main" | sudo tee /etc/apt/sources.list.d/brave-browser-release.list

sudo apt update
sudo apt install brave-browser -y 

sudo snap remove --purge firefox
sudo snap remove --purge desktop-security-center
sudo snap remove --purge firmware-updater
sudo snap remove --purge hwctl
sudo snap remove --purge prompting-client
sudo snap remove --purge snap-store
sudo snap remove --purge snapd-desktop-integration

# https://github.com/developerabishek/ubuntu-unbloater/blob/main/ubloat.sh

sudo snap remove --purge gnome-46-2404
sudo snap remove --purge mesa-2404
sudo snap remove --purge gtk-common-themes
sudo snap remove --purge core24
sudo snap remove --purge bare

sudo snap remove --purge snapd

sudo apt purge snapd -y

sudo rm -rf /snap
sudo rm -rf /var/snap
sudo rm -rf /var/lib/snapd
sudo rm -rf /var/cache/snapd

sudo apt-mark hold snapd

sudo apt autoremove --purge -y
sudo apt autoclean


sudo apt install wget gpg apt-transport-https -y

wget -qO- https://packages.microsoft.com/keys/microsoft.asc | \
gpg --dearmor | sudo tee /usr/share/keyrings/packages.microsoft.gpg > /dev/null

echo "deb [arch=amd64,arm64,armhf signed-by=/usr/share/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" | \
sudo tee /etc/apt/sources.list.d/vscode.list

sudo apt update
sudo apt install code -y

curl -fsSL https://deb.nodesource.com/setup_current.x | sudo -E bash -
sudo apt install -y nodejs

curl -fsSL https://pgp.mongodb.com/server-9.asc | \
  sudo gpg -o /usr/share/keyrings/mongodb-server-9.gpg \
  --dearmor
  
CODENAME=$(. /etc/os-release && echo "$VERSION_CODENAME")

echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-9.gpg ] https://repo.mongodb.org/apt/ubuntu ${CODENAME}/mongodb-org/9.0 multiverse" | \
  sudo tee /etc/apt/sources.list.d/mongodb-org-9.0.list
  
sudo apt update
sudo apt install -y mongodb-org

sudo systemctl start mongod
sudo systemctl enable mongod

sudo systemctl status mongod

mongod --version
mongosh --version

sudo reboot

sudo npm i -g nodemon dep-check npm-check-updates

# installing docker
sudo apt install ca-certificates curl -y

sudo install -m 0755 -d /etc/apt/keyrings

sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  -o /etc/apt/keyrings/docker.asc

sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo apt update

sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: resolute
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
apt-cache policy docker-ce

sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y

sudo systemctl start docker
sudo systemctl enable docker

sudo usermod -aG docker $USER
sudo apt install util-linux-extra
newgrp docker

docker run hello-world

cd /tmp
wget https://dl.pstmn.io/download/latest/linux_64 -O postman.tar.gz

sudo tar -xzf postman.tar.gz -C /opt

sudo ln -sf /opt/Postman/app/Postman /usr/local/bin/postman

sudo tee /usr/share/applications/postman.desktop > /dev/null <<'EOF'
[Desktop Entry]
Name=Postman
Comment=API Development Environment
Exec=/opt/Postman/app/Postman %U
Icon=/opt/Postman/app/resources/app/assets/icon.png
Terminal=false
Type=Application
Categories=Development;
EOF
