#!/bin/bash

set -e

# Version for Yandex-Cloud

destination_folder=/etc/openvpn/server

if [ ! -f $destination_folder/server.conf ]; then	
        touch $destination_folder/server.conf
else	
	mv $destination_folder/server.conf $destination_folder/server.bak  
	echo "old config save at $destination_folder/server_bak.conf"
        touch $destination_folder/server.conf
fi

cat > "$destination_folder/server.conf" <<EOF
port 1194
proto udp
dev tun

ca ca.crt
cert server.crt
key server.key
dh none
tls-crypt ta.key

server 10.8.0.0 255.255.255.0
push "redirect-gateway def1"
;push "dhcp-option DNS 1.1.1.1"

chiper AES-256-GCM
auth SHA256
keepalive 10 60
persist-key
persist-tun

user nobody
group nogroup

status /var/log/openvpn-status.log
verb 3 
EOF

echo "configure server created succesfull at $destination_folder/"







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
 
