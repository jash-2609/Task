#!/bin/bash
apt update -y
apt install apache2 git -y
systemctl start apache2
systemctl enable apache2
cd /var/www/html || exit
git clone https://github.com/hamsahmedansari/axiom-whatsapp-ui-homePage.git
mv axiom-whatsapp-ui-homePage/* .
tail -f /var/log/apache2/access.log
