#!/bin/bash


secret_key=/home/$USER/easy-rsa/ta.key
destination_folder=/etc/openvpn/server/

cd ~/easy-rsa

if [ -f $secret_key ]; then
       	echo "secret key exist at $secret_key"
	exit 0	
else	
	openvpn --genkey --secret ta.key
	sudo cp ta.key $destination_folder
	echo "secret key alright at $secret_key"
fi       	
