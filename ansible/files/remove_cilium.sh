#!/bin/bash

sudo ip link delete cilium_host
sudo ip link delete cilium_vxlan
sudo iptables-save | grep -iv cilium | sudo iptables-restore
sudo ip6tables-save | grep -iv cilium | sudo ip6tables-restore
sudo rm -rf /etc/cni/net.d /var/lib/cilium /var/run/cilium
# sudo reboot
