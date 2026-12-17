#!/bin/bash


# Setup install script

./install_files/firewalld.sh
./install_files/openvpn_easyrsa.sh
./install_files/tls_crypto_vpn.sh
./install_files/generation_cert_keys.sh
sudo ./install_files/setup_vpn_main_config.sh
#./iptables.sh
#./start_openvpn_service.sh
#./setup_client_main_config.sh
#./make_config.sh
