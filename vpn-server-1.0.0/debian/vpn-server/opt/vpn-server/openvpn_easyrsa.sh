#!/bin/bash

server_key=/home/$USER/easy-rsa/pki/private/server.key
dir_destination=/etc/openvpn/server/

sudo apt update
sudo apt install openvpn
	

if [ -f $dir_destination/server.crt ]; then
       	echo "Server key exist at $dir_destination!"
       	
else			
	cd ~/easy-rsa
	./easyrsa gen-req server	
	sudo cp $server_key /etc/openvpn/server/
	./easyrsa sign-req server server
	sudo find ~/easy-rsa/ -type f -name '*.crt' -exec cp {} /etc/openvpn/server \;
fi	
