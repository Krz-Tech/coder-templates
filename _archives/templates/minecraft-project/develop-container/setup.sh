#!/bin/bash

NAME="mc-develop-container"
DOCKERFILE_PATH="coder/."

# Optional
DISPLAY_NAME="Krz-Tech Minecraft Project | DevConatainer"
DESCRIPTION="https://github.com/Krz-Tech/minecraft-project"
ICON="/icon/docker.svg"
TAGS="[docker, containers]"
#= = = = = = = = = =
# Scripts
#= = = = = = = = = =

PREFIX="Coder | ${NAME} >>"

BuildAndPushImage () {
    echo "${PREFIX} Building and pushing image"
    docker build --platform linux/amd64 -t kurazutech/${NAME}:latest ${DOCKERFILE_PATH}
    docker push kurazutech/${NAME}:latest
}

PushTemplate () {
    echo "${PREFIX} Pushing template"
    coder templates push -d coder -y $NAME
}

UpdateTemplateMetadata () {
    echo "*" * 10
    echo "${PREFIX} Updating template metadata"
    coder templates edit --display-name "$DISPLAY_NAME" --description "$DESCRIPTION" --icon "$ICON" "$NAME" 
}

# Dockerfile Build & Push
BuildAndPushImage

# Coder Template Push & Metadata Update
PushTemplate
UpdateTemplateMetadata