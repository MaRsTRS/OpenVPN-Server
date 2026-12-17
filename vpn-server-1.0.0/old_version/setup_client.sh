#!/bin/bash

set -e

# Version for Yandex-Cloud

dir_source=/opt/vpn-server/client.conf
dir_destination=/home/$USER/clients/

if [ ! -d $dir_destination/files ]; then
	mkdir -p ~/clients/files
	sudo cp $dir_source $dir_destination
else
	echo "Directory $dir_destination exist"
	exit 0
fi	



#Version for Linux_LTS

#dir_source=/usr/share/doc/openvpn/examples/sample-config-files/
#dir_destination=/home/$USER/clients/
#replace_conf=$dir_destination/client.conf

#if [ ! -f $dir_source/client.conf ]; then
#	echo "Configure file is non exist at $dir_source... Please check config files openvpn-server"
#	exit 0
#else	
#	mkdir -p ~/clients/files
#	sudo cp $dir_source/client.conf $dir_destination
#	echo "Config file allright copy at $dir_destination..."	

#fi

# Add and replace configure at client.conf

#sudo sed -i 's/;tls-crypt ta.key 1/tls-crypt ta.key 1/' $replace_conf

#sudo sed -i 's/cipher AES-256-CBC/;cipher AES-256-CBC/' $replace_conf
#sudo sed -i '/;cipher AES-256-CBC/a\cipher AES-256-GCM' $replace_conf
#sudo sed -i '/cipher AES-256-GCM/a\auth SHA256' $replace_conf
#sudo sed -i '/auth SHA256/a\key-direction 1' $replace_conf

#sudo sed -i 's/;user nobody/user nobody/' $replace_conf
#sudo sed -i 's/;group nobody/group nobody/' $replace_conf

#sudo sed -i 's/ca ca.crt/;ca ca.crt/' $replace_conf
#sudo sed -i 's/cert client.crt/;cert client.crt/' $replace_conf
#sudo sed -i 's/key client.key/;key client.key/' $replace_conf


# Add strings for linux-clients

#sudo sed -i '/key-direction 1/a\# Configure for linux-clients' $replace_conf
#sudo sed -i '/# Configure for linux-clients/a\;script-security 2' $replace_conf
#sudo sed -i '/;script-security 2/a\;up /etc/openvpn/update-resolv-conf' $replace_conf
#sudo sed -i '/;up /etc/openvpn/update-resolv-conf/a\;down /etc/openvpn/update-resolv-conf' $replace_conf


# Add strings for clients used systemd-resolved

#sudo sed -i '/;down /etc/openvpn/update-resolv-conf/a\# Configure for clients used systemd-resolved' $replace_conf
#sudo sed -i '/# Configure for clients used systemd-resolved/a\;script-security 2' $replace_conf
#sudo sed -i '/;script-security 2/a\;up /etc/openvpn/update-systemd-resolved' $replace_conf
#sudo sed -i '/;up /etc/openvpn/update-systemd-resolved/a\;down /etc/openvpn/update-systemd-resolved' $replace_conf
#sudo sed -i '/;down /etc/openvpn/update-systemd-resolved/a\;down-pre' $replace_conf
#sudo sed -i '/;down-pre/a\;dhcp-option DOMAIN-ROUTE' $replace_conf

