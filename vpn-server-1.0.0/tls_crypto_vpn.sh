#!/bin/bash


secret_key=/home/$USER/easy-rsa/ta.key
dir_destination=/etc/openvpn/server/ta.key


if [ -f $dir_destination ]; then
       	echo "secret key exist at $dir_destination"
	exit 0	

else	
	cd ~/easy-rsa
	openvpn --genkey --secret ta.key
	sudo cp ta.key $dir_destination
	echo "secret key alright at $dir_destination"
fi       	
