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
RUN useradd -ms /bin/bash user
USER user

WORKDIR /home/user/project

# Copy source code
COPY . .

# Build the project
RUN cmake -B build -S .
RUN cmake --build build

# Set the entrypoint
ENTRYPOINT ["./build/my_executable"]
