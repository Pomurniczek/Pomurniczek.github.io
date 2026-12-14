#!/bin/bash
# Routing + NAT (maskarada). Uruchom: sudo bash nat.sh
WAN=WAN        # nazwa karty WAN (np. enp0s3 jeśli nie zmieniałeś w netplanie)

sudo sed -i 's/^#\?net.ipv4.ip_forward=.*/net.ipv4.ip_forward=1/' /etc/sysctl.conf
grep -q '^net.ipv4.ip_forward=1' /etc/sysctl.conf || echo 'net.ipv4.ip_forward=1' | sudo tee -a /etc/sysctl.conf
sudo sysctl -p

sudo iptables -t nat -A POSTROUTING -o "$WAN" -j MASQUERADE

# zapis reguł (przy instalacji odpowiedz: Tak, Tak)
sudo apt install -y iptables-persistent
sudo iptables-save
sudo iptables -t nat -L
