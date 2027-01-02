#!/bin/sh

PATHROOT=$(realpath $0 | grep -Po '^.*(?=/)')
if [ $(realpath .) != "$PATHROOT" ]; then
 echo 'Run from directory'
 exit 1
fi

serial=$(cat serial)

openssl req \
 -subj "$(sed '1!d' subj)web/" \
 -addext 'basicConstraints=critical,CA=FALSE' \
 -addext 'keyUsage=critical,digitalSignature,keyEncipherment,keyAgreement' \
 -addext 'extendedKeyUsage=critical,serverAuth' \
 -noenc \
 -newkey rsa:2048 -keyout clients/web.pem \
 -out clients/web.csr
openssl ca -config meta/openssl.cnf -in clients/web.csr -notext
mv clients/$serial.pem clients/web.crt
