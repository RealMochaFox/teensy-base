// teensy-base - hello world
//
// Teensy++ 2.0 onboard LED is on pin 6.
// If you swap to another board, update LED_PIN:
//   - Teensy 2.0:                  pin 11
//   - Teensy LC / 3.x / 4.x:       pin 13
// And update BOARD in mise.toml + MCU in boards.mk accordingly.

const int LED_PIN = 6;

void setup() {
  pinMode(LED_PIN, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  digitalWrite(LED_PIN, HIGH);
  Serial.println("Hello, Teensy++ 2.0!");
  delay(500);
  digitalWrite(LED_PIN, LOW);
  delay(500);
}
