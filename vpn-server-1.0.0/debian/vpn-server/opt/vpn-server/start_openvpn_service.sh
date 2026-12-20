#!/bin/bash

sudo systemctl -f enable openvpn-server@server.service
sudo systemctl start openvpn-server@server.service
sudo systemctl restart openvp-server@server.service
sudo systemctl status openvpn-server@server.service
