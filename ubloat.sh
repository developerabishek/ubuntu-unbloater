sudo apt update 
sudo apt upgrade 

gsettings set org.gnome.desktop.interface enable-animations false
gsettings set org.gnome.shell.extensions.ding show-home false

sudo apt install curl

sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg

echo "deb [signed-by=/usr/share/keyrings/brave-browser-archive-keyring.gpg] https://brave-browser-apt-release.s3.brave.com/ stable main" | sudo tee /etc/apt/sources.list.d/brave-browser-release.list

sudo apt update
sudo apt install brave-browser

sudo snap remove --purge firefox
sudo snap remove --purge desktop-security-center
sudo snap remove --purge firmware-updater
sudo snap remove --purge hwctl
sudo snap remove --purge prompting-client
sudo snap remove --purge snap-store
sudo snap remove --purge snapd-desktop-integration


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

sudo reboot

