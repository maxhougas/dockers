FROM alpine:3

RUN adduser -Dh /home/user user 
WORKDIR /home/user 
