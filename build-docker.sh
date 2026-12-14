#!/bin/bash
VERSION=1.0
USERNAME=kanzuke
IMAGE_NAME="random-image-wallpaper"

docker build -t $IMAGE_NAME .
docker tag $IMAGE_NAME $USERNAME/$IMAGE_NAME:$VERSION
docker tag $IMAGE_NAME $USERNAME/$IMAGE_NAME:latest
docker push $USERNAME/$IMAGE_NAME:$VERSION
docker push $USERNAME/$IMAGE_NAME:latest