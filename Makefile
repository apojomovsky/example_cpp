.PHONY: build cmake compile run shell debug clean

# Define and export variables using shell.
# 'export' makes them available as environment variables
# to all commands run by this Makefile.
export UID := $(shell id -u)
export GID := $(shell id -g)
export UNAME := ${USER}

# Build the docker image
build:
	@docker compose build dev

# Run CMake to configure the project
# Depends on the image being built
cmake: build
	@mkdir -p build # Create build dir on host
	@docker compose run --rm dev cmake -B build -S .

# Compile the project
# Depends on CMake being run
compile: cmake
	@docker compose run --rm dev cmake --build build

# Run the compiled executable
# Depends on the project being compiled
run: compile
	@docker compose run --rm dev ./build/my_executable

# Open a shell in the container
# Depends on the image being built
shell: build
	@docker compose run --rm dev /bin/bash

# Run gdbserver using 'up' to correctly handle Ctrl+C
# Depends on the project being compiled
debug: compile
	@docker compose up debug --force-recreate --remove-orphans

# Clean the build directory
clean:
	@rm -rf build
