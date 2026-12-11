#!/bin/bash


# Setup install script

./firewalld.sh
./openvpn_easyrsa.sh
./tls_crypto_vpn.sh
./generation_cert_keys.sh

# Copy configure server file
#sudo cp /opt/vpn-server/server.conf /etc/openvpn/server/
#sudo cp /opt/vpn-server/client.conf ~/client/

sudo ./iptables.sh
./start_openvpn_service.sh
./make_config.sh
