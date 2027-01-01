#!/bin/bash

PATHROOT=$(realpath $0 | grep -Po '^.*(?=/)')
if [ $(realpath .) != "$PATHROOT" ]; then
 echo 'Run from directory'
 exit 1
fi

openssl ca -config meta/openssl.cnf -updatedb
openssl ca -config meta/openssl.cnf -gencrl -out crl.pem
