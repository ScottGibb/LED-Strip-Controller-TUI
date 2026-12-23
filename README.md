# Python Command Line Interface

[![MegaLinter](https://github.com/ScottGibb/LED-Strip-Controller-TUI/actions/workflows/mega-linter.yaml/badge.svg)](https://github.com/ScottGibb/LED-Strip-Controller-TUI/actions/workflows/mega-linter.yaml)

![Languages and Tools](./docs/langauges_and_tools.drawio.svg)

## Summary

The Python command Line interface is a very simple python interface which allows the user to talk to the hardware. This can be done using any of the hardware communication methods. Provided the hardware is configured as such. The interface is very simple and allows the user to control the hardware through a series of questions. The architecture of this system is shown below:

![System Diagram](./docs/cmd_line_system_diagram.drawio.svg)

## Run locally

From the repository root with uv and Python 3.10 or newer, run the following commands.

```sh
uv sync --locked
uv run --locked src/Main.py
```

Edit dependencies in `pyproject.toml` and run `uv lock` to update `uv.lock`.

## Run with Docker

Run `sh run.sh` from the repository root to build the image and start the interactive controller.
Choose `TCP-IP` and enter the controller's address and port.

For serial communication, pass the device to Docker and grant access to its group.
For example, on Linux with a controller at `/dev/ttyUSB0`, run the following commands.

```sh
docker build -t cmdline-controller:v1 .
docker run -it --rm --device /dev/ttyUSB0 --group-add "$(stat -c %g /dev/ttyUSB0)" cmdline-controller:v1
```

Choose `Serial` and enter `/dev/ttyUSB0` when prompted. The separate Compose example runs the controller in privileged mode and includes Portainer.

## Useful Links

- [Docker](https://docs.docker.com/)
- [Portainer](https://www.portainer.io/)
- [Python](https://www.python.org/)
- [PySerial](https://pyserial.readthedocs.io/en/latest/)
