#!/bin/bash

set -e

# Version for Yandex-Cloud

destination_folder=/home/$USER/clients

mkdir -p ~/clients/files

if [ ! -f $destination_folder/client.conf ]; then
	touch $destination_folder/client.conf

else
	sudo mv $destination_folder/client.conf $destination_folder/client.bak
	echo "old config save at $destination_folder"
	touch $destination_folder/client.conf
fi

cat > "$destination_folder/client.conf" <<EOF
client
proto udp
remote x.x.x.x 1194
dev tun


;ca ca.crt
;cert server.crt
;key server.key
;tls-crypt ta.key

user nobody
group nogroup

resolv-retry infinite
remote-cert-tls server
nobind

cipher AES-256-GCM
auth SHA256
key-direction 1
persist-key
persist-tun

verb 3
EOF

echo "configure client created succesfull at $destination_folder" 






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
 
