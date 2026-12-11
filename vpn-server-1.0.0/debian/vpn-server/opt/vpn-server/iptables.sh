#!/bin/bash

# Start OpenVPN Service


if [ $# -eq 0 ]; then
	echo "Needed three arguments: interface protocol port"
else
	exit 0
fi	

sed -i 's/#net.ipv4.ip_forward=1/net.ipv4.ip_forward/' /etc/sysctl.conf
sudo sysctl -p

# Access iptables rules

eth=$1
proto=$2
port=$3

#OpenVPN rules

iptables -A INPUT -i "$eth" -m state --state NEW -p "$proto" --dport "$port" -j ACCEPT

#Allow tunnel interface connections to OpenVPN server
iptables -A INPUT -i tun+ -j ACCEPT

#Allow tunnel interface connections to be forwarded through other interfaces
iptables -A FORWARD -i tun+ -j ACCEPT
iptables -A FORWARD -i tun+ -o "$eth" -m state --state RELATED,ESTABLISHED -j ACCEPT
iptables -A FORWARD -i "$eth" -o tun+ -m state --state RELATED,ESTABLISHED -j ACCEPT

#NAT the VPN client traffic to the internet
iptables -t nat -A POSTROUTING -s 10.8.0.0/24 -o "$eth" -j MASQUERADE

