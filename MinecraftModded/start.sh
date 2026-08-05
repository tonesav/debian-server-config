#!/bin/bash
# start the minecraft server

NAME=minecraft-server-modded
VOLUME=$HOME/pods/minecraft modded/data

podman ps | grep $NAME && exit

TAG=java21-alpine

podman run -d -it -p 25565:25565 -e EULA=TRUE -v mc-data:/data --name mc-server itzg/minecraft-server
