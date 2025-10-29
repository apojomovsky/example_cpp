#!/bin/bash
docker run --rm -it --cap-add=SYS_PTRACE --security-opt seccomp=unconfined \
    -v $(pwd):/home/user/project \
    -p 1234:1234 \
    my-cpp-dev-environment:latest \
    gdbserver :1234 ./build/my_executable
