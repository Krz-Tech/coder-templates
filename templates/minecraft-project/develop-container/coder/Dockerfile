# FROM --platform=linux/amd64 ubuntu:latest
FROM ubuntu:latest

SHELL ["/bin/bash", "-c"]
ENV DEBIAN_FRONTEND=noninteractive

# All setup in a single RUN layer
RUN apt-get update && apt-get upgrade -y --no-install-recommends && \
    apt-get install -y --no-install-recommends \
    curl \
    git \
    jq \
    locales \
    nano \
    rsync \
    sudo \
    systemd \
    systemd-sysv \
    tzdata \
    unzip \
    wget \
    tmux \
    file \
    openjdk-21-jre-headless && \
    # Setup timezone (UTC+9 / Asia/Tokyo)
    ln -sf /usr/share/zoneinfo/Asia/Tokyo /etc/localtime && \
    echo "Asia/Tokyo" > /etc/timezone && \
    # Setup locale
    locale-gen ja_JP.UTF-8 && \
    # Setup user
    userdel -r ubuntu && \
    useradd coder --create-home --shell=/bin/bash --uid=1000 --user-group && \
    echo "coder ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/nopasswd && \
    # Cleanup
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /usr/share/doc/* /usr/share/man/*

ENV LANG=ja_JP.UTF-8 LANGUAGE=ja_JP.UTF-8 LC_ALL=ja_JP.UTF-8 TZ=Asia/Tokyo

USER coder