#!/bin/sh

BITS=${1-2048}

openssl dhparam -out dh$BITS.pem $BITS
