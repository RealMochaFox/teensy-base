# teensy-base

Hello world for Teensy devboards. Currently targeting **Teensy++ 2.0**
(AT90USB1286, 8-bit AVR) — blinks the onboard LED on pin 6 and prints
"Hello, Teensy++ 2.0!" to USB serial once per cycle.

The build system is designed so that swapping to a different Teensy board
(Teensy 2.0, LC, 3.x, 4.x) is a one-line change in `mise.toml`.

## Prerequisites

### 1. Install [mise](https://mise.jdx.dev)

```sh
curl https://mise.run | sh
```

### 2. Install Homebrew dependencies

`teensy_loader_cli` doesn't ship as a prebuilt binary release, so it's
managed through Homebrew rather than mise:

```sh
brew install teensy_loader_cli libusb
```

- **`teensy_loader_cli`** — flashes the compiled `.hex` to the Teensy via
  the HalfKay bootloader.
- **`libusb`** — required by `teensy_loader_cli` for USB device access.

### 3. Install mise-managed tools

From the project root:

```sh
mise install        # installs arduino-cli
make install-deps   # installs the teensy:avr core via arduino-cli
```

The Teensy core is installed into the project-local `.arduino/` directory
(controlled by `ARDUINO_DIRECTORIES_DATA` in `mise.toml`) to keep the
project self-contained.

## Build & Flash

```sh
make          # compile
make flash    # compile + upload (press the reset button on the Teensy when prompted)
make monitor  # open serial monitor at 9600 baud (auto-detects port)
make clean    # remove build artifacts
make info     # print the resolved BOARD / FQBN / MCU / PORT
```

## Adding Arduino libraries

No libraries are imported by default. To add one:

```sh
make lib-search LIB=Bounce2
make lib-install LIB=Bounce2
```

Installed libraries live under `.arduino/user/libraries/` and are
automatically discovered by `arduino-cli compile`.

## Switching boards

The build system abstracts board selection behind a single `BOARD` variable.

1. Edit `mise.toml` and change `BOARD = "teensypp2"` to one of the
   supported values (see the table in `mise.toml` or `boards.mk`).
2. If the board you want isn't active yet, uncomment the matching block
   in `boards.mk`.
3. Update `LED_PIN` in `src/main.ino` if the onboard LED pin differs:
   - Teensy++ 2.0: **pin 6** (current)
   - Teensy 2.0: pin 11
   - Teensy LC / 3.x / 4.x: pin 13
4. Optional: in `.vscode/c_cpp_properties.json`, swap the active
   configuration to the matching example (a Teensy 4.1 example is
   included, commented out).
5. Verify and rebuild:

```sh
make info
make clean build flash
```

## Project layout

```
teensy-base/
├── .vscode/              VS Code recommended extensions, settings, IntelliSense
├── src/main.ino          The sketch
├── lib/                  Local libraries (empty by default)
├── mise.toml             Tool pinning + env vars (BOARD lives here)
├── boards.mk             BOARD -> FQBN + MCU mapping
├── Makefile              build / flash / monitor / clean / lib-install
└── README.md             You are here
```

## VS Code

Opening the folder in VS Code will prompt to install the recommended
extensions (`extensions.json`): C/C++, Makefile Tools, Arduino, EditorConfig,
and mise integration. IntelliSense is configured for the Teensy++ 2.0 core
out of the box, with a commented-out Teensy 4.1 example for reference.
