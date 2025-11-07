ARG UNAME=alexis
ARG UID=1000
ARG GID=1000

FROM ubuntu:24.04

ARG UNAME
ARG UID
ARG GID

# Install dependencies
RUN apt-get update && \
    apt-get install -y \
    build-essential \
    clang \
    clangd \
    cmake \
    gdb \
    gdbserver

# Create a non-root user that matches host
# - Delete existing user/group with same UID/GID if they exist
# - Create the new group
# - Create the new user
RUN if getent passwd $UID >/dev/null 2>&1; then \
      EXISTING_USER=$(getent passwd $UID | cut -d: -f1); \
      userdel -f $EXISTING_USER; \
    fi && \
    if getent group $GID >/dev/null 2>&1; then \
      EXISTING_GROUP=$(getent group $GID | cut -d: -f1); \
      groupdel $EXISTING_GROUP; \
    fi && \
    groupadd -g $GID $UNAME && \
    useradd -ms /bin/bash -u $UID -g $GID $UNAME
