# building a modified Kernel + modules
FROM lpenz/debian-etch-i386-minbase AS package-builder
ARG DEBIAN_FRONTEND=noninteractive
ARG ARCH=i386
ARG CONCURRENCY_LEVEL=4

# Preparing Environment
RUN (echo "deb http://archive.debian.org/debian etch main contrib non-free" > /etc/apt/sources.list) && \
    (echo "deb-src http://archive.debian.org/debian etch main contrib non-free" >> /etc/apt/sources.list) && \
    mkdir -p /usr/src/modules &&\
    apt-get update && \
    apt-get install -y  aptitude build-essential quilt cvs unzip git-core ncurses-dev