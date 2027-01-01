FROM alpine:3

WORKDIR /root/
RUN apk add --no-cache openvpn
