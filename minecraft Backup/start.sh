#!/bin/bash
# start the minecraft server

NAME=minecraft-server
VOLUME=$HOME/pods/minecraft/data

podman ps | grep $NAME && exit

TAG=java21-alpine

podman run -d -it -p 25565:25565 -e EULA=TRUE -v mc-data:/data --name mc-server itzg/minecraft-server
