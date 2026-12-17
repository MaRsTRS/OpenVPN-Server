#!/bin/bash

sudo apt update
sudo apt install firewalld


if [ $? == 0 ]; then
	sudo systemctl enable firewalld
	sudo systemctl start firewalld
else
	echo "Programm is not started! Please, check logg!"
fi

if [ $? == 0 ]; then
	sudo firewall-cmd --zone=public --add-port=1194/udp --permanent	
	sudo systemctl reload firewalld
	sudo systemctl status firewalld.service

else 
	echo "Error! Please, check 'journalctl -xeu firewalld.service'"
fi	
