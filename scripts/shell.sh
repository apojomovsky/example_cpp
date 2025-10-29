#!/bin/bash
docker run --rm -it \
    -v $(pwd):/home/user/project \
    my-cpp-dev-environment:latest /bin/bash
