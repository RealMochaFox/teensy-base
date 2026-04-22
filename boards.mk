# boards.mk — maps the BOARD env var (set in mise.toml) to the correct
# arduino-cli FQBN and teensy_loader_cli --mcu flag.
#
# To add a new Teensy board: uncomment its block below (or add your own).
# To switch boards: change BOARD in mise.toml, then run `make info` to verify.

ifeq ($(BOARD),teensypp2)
  FQBN := teensy:avr:teensypp2
  MCU  := at90usb1286
else ifeq ($(BOARD),teensy2)
  FQBN := teensy:avr:teensy2
  MCU  := atmega32u4

# --- Commented alternatives; uncomment the block you need ---
#
# else ifeq ($(BOARD),teensyLC)
#   FQBN := teensy:avr:teensyLC
#   MCU  := mkl26z64
# else ifeq ($(BOARD),teensy31)
#   FQBN := teensy:avr:teensy31
#   MCU  := mk20dx256
# else ifeq ($(BOARD),teensy35)
#   FQBN := teensy:avr:teensy35
#   MCU  := mk64fx512
# else ifeq ($(BOARD),teensy36)
#   FQBN := teensy:avr:teensy36
#   MCU  := mk66fx1m0
# else ifeq ($(BOARD),teensy40)
#   FQBN := teensy:avr:teensy40
#   MCU  := imxrt1062
# else ifeq ($(BOARD),teensy41)
#   FQBN := teensy:avr:teensy41
#   MCU  := imxrt1062

else
  $(error Unknown BOARD '$(BOARD)'. Set BOARD in mise.toml to one of the values listed in boards.mk.)
endif
