#!/bin/sh

sed -i 's:_NAME:monkeysinc-ca:' openssl.cnf
openssl req -x509 -days 99999 -noenc -newkey rsa -keyout    ca.pem -out   ca.crt --config openssl.cnf
sed -i 's:monkeysinc-ca:monkeysinc-ovpn:' openssl.cnf
openssl req -x509 -days 99999 -noenc -newkey rsa -keyout servi.pem -out serv.crt -CA ca.crt -CAkey ca.pem --config openssl.cnf
sed -i 's:monkeysinc-ovpn:_NAME:' openssl.cnf
#openssl dhparam -out dh2048.pem 2048
