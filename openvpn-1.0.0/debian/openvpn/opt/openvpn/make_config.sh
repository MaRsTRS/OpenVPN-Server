#!/bin/bash

# Client Identifier

KEY_DIR=/home/$USER/clients/keys
OUTPUT_DIR=/home/$USER/clients/files
CLIENT_CONFIG=/home/$USER/clients/client.conf

cat ${CLIENT_CONFIG} \
<(echo -e '<ca>') \
${KEY_DIR}/ca.crt \
<(echo -e '<\ca>\n<cert>') \
${KEY_DIR}/${1}.crt \
<(echo -e '</cert>\n<key>') \
${KEY_DIR}/${1}.key \
<(echo -e '</key>\n<tls-crypt>') \
${KEY_DIR}/ta.key \
<(echo -e '</tls-crypt>') \
> ${OUTPUT_DIR}/${1}.ovpn 
