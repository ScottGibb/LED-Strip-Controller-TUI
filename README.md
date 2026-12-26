# Python Command Line Interface

[![MegaLinter](https://github.com/ScottGibb/LED-Strip-Controller-TUI/actions/workflows/mega-linter.yaml/badge.svg)](https://github.com/ScottGibb/LED-Strip-Controller-TUI/actions/workflows/mega-linter.yaml)

![Languages and Tools](./docs/langauges_and_tools.drawio.svg)

## Summary

The Python command Line interface is a very simple python interface which allows the user to talk to the hardware. This can be done using any of the hardware communication methods. Provided the hardware is configured as such. The interface is very simple and allows the user to control the hardware through a series of questions. The architecture of this system is shown below:

![System Diagram](./docs/cmd_line_system_diagram.drawio.svg)

## Run locally

Use Python 3.10+, uv and Git with access to the private `commitment-info`
repository. The controller pins it at `vendor/commitment-info`. Run the
submodule update after cloning or changing branches, then start the app.

```sh
git submodule update --init --recursive
uv run --locked src/Main.py --version
uv run --locked src/Main.py
```

The version check exits before opening a connection. Git and a readable
`.git` directory are required. Edit dependencies in `pyproject.toml` and
run `uv lock` to update the lockfile.

## Run with Docker

Build from a full local clone. Docker installs the pinned library from
the local submodule. The version check exits before connecting to hardware.

```sh
git submodule update --init --recursive
docker build -t cmdline-controller:v1 .
docker run --rm --network none cmdline-controller:v1 --version
```

Docker copies the working tree alongside `.git` so Git can detect local
changes. Keep the image private because it contains the repository history
and the private dependency.

Use `sh run.sh` to build and run interactively. Choose `TCP-IP` and enter the
controller's address and port. For serial communication, pass the device to
Docker and grant access to its group. For example, on Linux with a controller at
`/dev/ttyUSB0`, use the following command.

```sh
docker run -it --rm --device /dev/ttyUSB0 --group-add "$(stat -c %g /dev/ttyUSB0)" cmdline-controller:v1
```

Choose `Serial` and enter `/dev/ttyUSB0` when prompted.
For Compose, run `docker compose build cmd_line_app`. The Compose example
uses privileged mode and includes Portainer.

## Useful Links

- [Docker](https://docs.docker.com/)
- [Portainer](https://www.portainer.io/)
- [Python](https://www.python.org/)
- [PySerial](https://pyserial.readthedocs.io/en/latest/)
