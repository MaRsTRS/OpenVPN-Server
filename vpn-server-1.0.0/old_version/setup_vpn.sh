#!/bin/bash

set -e

# Version for Yandex-Cloud

dir_source=/usr/share/doc/openvpn/examples/sample-config-files/
destination_folder=/etc/openvpn/server/server.conf

if [ -f $destination_folder/server.conf ]; then
	mv $destinationserver.conf 








# Old_Version for Linux_LTS

#dir_source=/usr/share/doc/openvpn/examples/sample-config-files/
#dir_destination=/etc/openvpn/server/
#replace_conf=/etc/openvpn/server/server.conf

#if [ ! -f $dir_source/server.conf ]; then
#	echo "Configure file is non exist at $dir_source... Please check config files openvpn-server"
#	exit 0
#else	
#	sudo cp $dir_source/server.conf $dir_destination
#	echo "Config file allright copy at $dir_destination..."	

#fi

# Add and replace configure at server.conf

#sudo sed -i 's/tls-auth ta.key 0/;tls-auth ta.key 0/' $replace_conf 
#sudo sed -i '/;tls-auth ta.key 0/a\tls-crypt ta.key' $replace_conf

#sudo sed -i 's/cipher AES-256-CBC/;cipher AES-256-CBC/' $replace_conf
#sudo sed -i '/;cipher AES-256-CBC/a\cipher AES-256-GCM' $replace_conf
#sudo sed -i '/cipher AES-256-GCM/a\auth SHA256' $replace_conf

#sudo sed -i 's/dh dh2048.pem/;dh dh2048.pem/' $replace_conf
#sudo sed -i '/;dh dh2048.pem/a\dh none' $replace_conf

#sudo sed -i 's/;user nobody/user nobody/' $replace_conf
#sudo sed -i 's/;group nobody/group nobody/' $replace_conf

# Config network vpn on server

#sudo sed -i 's/#net.ipv4.ip_forward=1/net.ipv4.ip_forward=1/' /etc/sysctl.conf
#sudo sysctl -p
 
