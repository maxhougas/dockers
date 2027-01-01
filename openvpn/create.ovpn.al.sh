#!/bin/sh

NETWORK=yodanet
SROOT=/root/
MOUNT=$(realpath $0 | grep -o '.*/')mount

docker create \
 --privileged \
 --device=/dev/net/tun \
 --network=$NETWORK --ip=172.31.255.2 \
 -p 0.0.0.0:1195:1195/udp \
 -v $MOUNT/serv.conf:$SROOT/serv.conf \
 -v $MOUNT/ca.crt:$SROOT/ca.crt \
 -v $MOUNT/serv.pem:$SROOT/serv.pem \
 -v $MOUNT/serv.crt:$SROOT/serv.crt \
 -v $MOUNT/crl.pem:$SROOT/crl.pem \
 --name ovpn maxhougas/ovpn:al \
 openvpn serv.conf


