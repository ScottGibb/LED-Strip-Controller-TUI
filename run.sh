#!/bin/sh
set -e

docker build -t cmdline-controller:v1 .
if [ "${1:-}" = "--version" ]; then
	exec docker run --rm cmdline-controller:v1 --version
fi
exec docker run -it --rm \
	--name LED-CMDline-Controller \
	cmdline-controller:v1
