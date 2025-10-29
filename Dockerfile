ARG UNAME=alexis
ARG UID=1000
ARG GID=1000

FROM ubuntu:24.04

# Install dependencies
RUN apt-get update && \
    apt-get install -y \
    build-essential \
    clang \
    cmake \
    gdb \
    gdbserver

# Create a non-root user
RUN groupadd -g $GID $UNAME && \
    useradd -ms /bin/bash -u $UID -g $GID $UNAME
