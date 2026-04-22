# teensy-base
#
# BOARD, SKETCH_DIR, SKETCH, BUILD_DIR, and TEENSY_BOARDS_URL come from
# mise.toml's [env] block. boards.mk translates BOARD -> FQBN + MCU.

include boards.mk

SKETCH_DIR        ?= src/main
SKETCH            ?= src/main/main.ino
BUILD_DIR         ?= build
TEENSY_BOARDS_URL ?= https://www.pjrc.com/teensy/package_teensy_index.json
PORT              ?= $(shell ls /dev/tty.usbmodem* 2>/dev/null | head -n1)
HEX               := $(BUILD_DIR)/$(notdir $(SKETCH)).hex

ARDUINO_CLI_FLAGS := --additional-urls $(TEENSY_BOARDS_URL)

.PHONY: all build flash monitor clean install-deps lib-install lib-search info help

all: build

help:
	@echo "Targets:"
	@echo "  install-deps   Install Teensy board support for arduino-cli"
	@echo "  build          Compile the sketch to $(BUILD_DIR)/"
	@echo "  flash          Build + upload via teensy_loader_cli (press reset button)"
	@echo "  monitor        Open serial monitor (set PORT=... if autodetect fails)"
	@echo "  lib-install    Install an Arduino library (LIB=<name>)"
	@echo "  lib-search     Search Arduino library registry (LIB=<query>)"
	@echo "  info           Print resolved BOARD/FQBN/MCU/PORT"
	@echo "  clean          Remove build artifacts"

install-deps:
	arduino-cli core update-index $(ARDUINO_CLI_FLAGS)
	arduino-cli core install teensy:avr $(ARDUINO_CLI_FLAGS)

build:
	@mkdir -p $(BUILD_DIR)
	arduino-cli compile \
		--fqbn $(FQBN) \
		--build-path $(abspath $(BUILD_DIR)) \
		$(ARDUINO_CLI_FLAGS) \
		$(SKETCH_DIR)

flash: build
	@test -f $(HEX) || (echo "ERROR: $(HEX) not found. Did build succeed?"; exit 1)
	@echo "Press the reset button on the Teensy when prompted..."
	teensy_loader_cli --mcu=$(MCU) -w -v $(HEX)

monitor:
	@test -n "$(PORT)" || (echo "ERROR: no serial port found. Specify with 'make monitor PORT=/dev/tty.usbmodemXXX'"; exit 1)
	arduino-cli monitor -p $(PORT) -c baudrate=9600

lib-install:
	@test -n "$(LIB)" || (echo "Usage: make lib-install LIB=<library-name>"; exit 1)
	arduino-cli lib install "$(LIB)"

lib-search:
	@test -n "$(LIB)" || (echo "Usage: make lib-search LIB=<query>"; exit 1)
	arduino-cli lib search "$(LIB)"

info:
	@echo "BOARD = $(BOARD)"
	@echo "FQBN  = $(FQBN)"
	@echo "MCU   = $(MCU)"
	@echo "PORT  = $(PORT)"
	@echo "HEX   = $(HEX)"

clean:
	rm -rf $(BUILD_DIR)
