#!/bin/bash

# Setup install script

./firewalld.sh
./openvpn_easyrsa.sh
./tls_crypto_vpn.sh
./generation_cert_keys.sh
./setup_vpn.sh
./start_openvpn_service.sh
./setup_client.sh
./make_config.sh
