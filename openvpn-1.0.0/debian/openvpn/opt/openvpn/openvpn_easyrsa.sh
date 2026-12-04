#!/bin/bash

server_key=/home/$USER/easy-rsa/pki/private/server.key


sudo apt update
sudo apt install openvpn

cd ~/easy-rsa
	

if [ -f $server_key ]; then
       	echo "Server key exist at $server_key!"
       	exit 0
else	
	./easyrsa gen-req server	
	sudo cp $server_key /etc/openvpn/server/
fi

./easyrsa sign-req server server

sudo find ~/easy-rsa/ -type f -name '*.crt' -exec cp {} /etc/openvpn/server \;
	
