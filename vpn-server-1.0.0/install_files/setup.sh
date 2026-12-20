#!/bin/bash


# Setup install script

./firewalld.sh
./openvpn_easyrsa.sh
./tls_crypto_vpn.sh
./generation_cert_keys.sh
sudo ./setup_vpn_main_config.sh
#./iptables.sh
#./start_openvpn_service.sh
#./setup_client_main_config.sh
#./make_config.sh
