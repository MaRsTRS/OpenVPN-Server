#!/bin/bash

sudo systemctl stop firewalld
sudo systemctl disable firewalld
sudo apt remove -y firewalld


sudo apt update
sudo apt install firewalld -y firewalld && \
sudo systemctl enable --now firewalld && \
sudo firewall-cmd --permanent --zone=public --add-port=1194/udp && \
sudo firewall-cmd --permanent --zone=public --add-masquerade && \
sudo firewall-cmd --permanent --zone=trusted --add-interface=tun0 && \
sudo systemctl reload firewalld
sudo systemctl status firewalld.service

