#!/bin/bash

set -e

secret_key=/home/$USER/easy-rsa/pki/private/client-1.key
destination_folder=/home/$USER/clients/keys/
if [ -f $destination_folder/client-1.key ]; then
	echo "Secret key exist at $destination_folder"
	exit 0
else	
	
	mkdir -p ~/clients/keys/
	chmod -R 700 ~/clients
	cd ~/easy-rsa
	./easyrsa gen-req client-1
       	cp $secret_key $destination_folder
	./easyrsa sign-req client client-1
fi
# Copy all files at destination folder
#cp ~/easy-rsa/ta.key $destination_folder
find ~/easy-rsa -type f \( -name 'ta.key' -o -name 'ca.crt' \) -exec cp {} $destination_folder \; 
find ~/easy-rsa -type f -name 'client-1.crt' -exec cp {} $destination_folder \;

if [ $? == 0 ]; then

	echo "All files allright copy at $destination_folder..."
fi	
sudo chown marstrs:marstrs ~/clients/keys/*


