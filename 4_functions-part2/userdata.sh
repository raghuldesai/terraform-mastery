#!/bin/bash
sudo -u ubuntu sudo apt update
sudo -u ubuntu sudo apt install -y nginx
sudo -u ubuntu sudo apt install -y git
git clone https://github.com/saikiranpi/SecOps-game.git /SecOps-game
sudo -u ubuntu sudo  rm -rf /var/www/html/*
sudo -u ubuntu sudo  cp /SecOps-game/index.html /var/www/html/index.html
echo "<h1>Taint & Remote-Exec Testing</h1>" >> /var/www/html/index.html
sudo -u ubuntu sudo  systemctl start nginx
sudo -u ubuntu sudo  systemctl enable nginx
sudo -u ubuntu sudo  systemctl is-active nginx
