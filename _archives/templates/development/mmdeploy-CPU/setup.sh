#!/bin/bash

NAME="mmdeploy-cpu"

# Optional
DISPLAY_NAME="MMDeploy CPU"
DESCRIPTION="https://github.com/open-mmlab/mmdeploy/blob/main/docker/CPU/Dockerfile"
ICON="/icon/docker.svg"
TAGS="[docker, containers, ai]"

#= = = = = = = = = =
# Scripts
#= = = = = = = = = =

PREFIX="Coder | ${NAME} >>"

PushTemplate () {
    echo "${PREFIX} Pushing template"
    coder templates push -d coder -y $NAME
}

UpdateTemplateMetadata () {
    echo "*" * 10
    echo "${PREFIX} Updating template metadata"
    coder templates edit --display-name "$DISPLAY_NAME" --description "$DESCRIPTION" --icon "$ICON" "$NAME" 
}

PushTemplate
UpdateTemplateMetadata