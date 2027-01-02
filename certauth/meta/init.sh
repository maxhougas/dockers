#!/bin/sh

PATHROOT=$(realpath $0 | grep -Po '^.*(?=/)')
if [ $(realpath .) != "$PATHROOT" ]; then
 echo 'Run from directory'
 exit 1
fi

echo -n '' > index.txt
echo '00' > serial
echo '00' > crlnumber
rm index.txt.attr
rm index.txt.old
rm index.txt.attr.old
rm serial.old
rm crlnumber.old
