#!/bin/sh

PATHROOT=$(realpath $0 | grep -Po '^.*(?=/)')
if [ $(realpath .) != "$PATHROOT" ]; then
 echo 'Run from directory'
 exit 1
fi

serial=$(cat meta/serial)

openssl req \
 -subj "$(sed '1!d' subj)ovpn/" \
 -addext 'basicConstraints=critical,CA:FALSE' \
 -addext 'keyUsage=critical,digitalSignature,keyEncipherment,keyAgreement' \
 -addext 'extendedKeyUsage=critical,serverAuth' \
 -noenc \
 -newkey rsa:2048 -keyout clients/openvpn.pem \
 -out clients/openvpn.csr
openssl ca -config meta/openssl.cnf -in clients/openvpn.csr -notext
mv clients/$serial.pem clients/openvpn.crt
