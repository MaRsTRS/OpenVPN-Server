#!/bin/bash

# Setup install script

./firewalld.sh
./openvpn_easyrsa.sh
./tls_crypto_vpn.sh
./generation_cert_keys.sh
./start_openvpn_service.sh
./make_config.sh
