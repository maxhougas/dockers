#!/bin/sh

PATHROOT=$(realpath $0 | grep -Po '^.*(?=/)')
if [ $(realpath .) != "$PATHROOT" ]; then
 echo 'Run from directory'
 exit 1
fi

if [ -z "$1" ]; then
 echo -n 'Client name [cli]: '
 read client
 if [ -z "$client" ]; then
  $client='cli'
 fi
else
 client=$1
fi

serial=$(cat meta/serial)

openssl req \
 -subj "$(sed '2!d' subj)$client/" \
 -addext 'basicConstraints=critical,CA=FALSE' \
 -addext 'keyUsage=critical,digitalSignature,keyEncipherment,keyAgreement' \
 -addext 'extendedKeyUsage=critical,clientAuth' \
 -noenc \
 -newkey rsa:2048 -keyout clients/$client.pem \
 -out clients/$client.csr
openssl ca -config meta/openssl.cnf -in clients/$client.csr -notext
mv clients/$serial.pem clients/$client.crt

cp ovpntemplate clients/$client.ovpn
echo '<ca>' >> clients/$client.ovpn
cat ca.crt >> clients/$client.ovpn
echo '</ca>' >> clients/$client.ovpn
echo '<cert>' >> clients/$client.ovpn
cat clients/$client.crt >> clients/$client.ovpn
echo '</cert>' >> clients/$client.ovpn
echo '<key>' >> clients/$client.ovpn
cat clients/$client.pem >> clients/$client.ovpn
echo '</key>' >> clients/$client.ovpn
