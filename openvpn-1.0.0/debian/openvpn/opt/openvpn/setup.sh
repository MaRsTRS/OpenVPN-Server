#!/bin/bash

# Setup install script

source /opt/openvpn/firewalld.sh
source /opt/openvpn/openvpn_easyrsa.sh
source /opt/openvpn/tls_crypto_vpn.sh
source /opt/openvpn/generation_cert_keys.sh
source /opt/openvpn/setup_vpn.sh
source /opt/openvpn/start_openvpn_service.sh
source /opt/openvpn/setup_client.sh
source /opt/openvpn/make_config.sh
