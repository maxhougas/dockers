#!/bin/sh

PATHROOT=$(realpath $0 | grep -Po '^.*(?=/)')
if [ $(realpath .) != "$PATHROOT" ]; then
 echo 'Run from directory'
 exit 1
fi

echo '' > index.txt
echo '00' > serial
echo '00' > crlnumber.txt
