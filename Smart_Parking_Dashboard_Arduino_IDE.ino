
#include <Servo.h>

// Component pin assignments
const int TRIG_PIN = 2;
const int ECHO_PIN = 3;

const int RED_LED = 4;
const int YELLOW_LED = 5;
const int GREEN_LED = 6;

const int EXIT_BUTTON = 7;
const int BUZZER = 8;
const int SERVO_PIN = 9;

// Parking settings
const int CAPACITY = 5;
const int DETECT_DISTANCE = 10;
const int CLEAR_DISTANCE = 15;

int occupied = 0;

bool gateOpen = false;
bool vehicleDetected = false;

bool lastReading = HIGH;
bool buttonState = HIGH;

unsigned long debounceTime = 0;
unsigned long gateOpenedAt = 0;

Servo parkingGate;

// Measure distance in centimetres
float measureDistance() {

  digitalWrite(TRIG_PIN, LOW);
  delayMicroseconds(2);

  digitalWrite(TRIG_PIN, HIGH);
  delayMicroseconds(10);

  digitalWrite(TRIG_PIN, LOW);

  unsigned long duration =
      pulseIn(ECHO_PIN, HIGH, 30000);

  if (duration == 0) {
    return -1;
  }

  return duration * 0.0343 / 2.0;
}

// Open the parking barrier
void openGate() {

  parkingGate.write(90);

  gateOpen = true;
  gateOpenedAt = millis();
}

// Close the parking barrier
void closeGate() {

  parkingGate.write(0);

  gateOpen = false;
}

// Update the LED indicators
void updateLEDs() {

  digitalWrite(RED_LED,
               occupied >= CAPACITY);

  digitalWrite(YELLOW_LED,
               gateOpen);

  digitalWrite(GREEN_LED,
               occupied < CAPACITY
               && !gateOpen);
}

// Handle vehicles leaving
void checkExitButton() {

  bool reading = digitalRead(EXIT_BUTTON);

  if (reading != lastReading) {
    debounceTime = millis();
  }

  if (millis() - debounceTime > 50) {

    if (reading != buttonState) {

      buttonState = reading;

      if (buttonState == LOW) {

        if (occupied > 0) {
          occupied--;
        }
      }
    }
  }

  lastReading = reading;
}

void setup() {

  Serial.begin(9600);

  pinMode(TRIG_PIN, OUTPUT);
  pinMode(ECHO_PIN, INPUT);

  pinMode(RED_LED, OUTPUT);
  pinMode(YELLOW_LED, OUTPUT);
  pinMode(GREEN_LED, OUTPUT);

  pinMode(EXIT_BUTTON, INPUT_PULLUP);
  pinMode(BUZZER, OUTPUT);

  parkingGate.attach(SERVO_PIN);

  closeGate();

  digitalWrite(BUZZER, LOW);

  updateLEDs();
}

void loop() {

  float distance = measureDistance();

  checkExitButton();

  bool nearVehicle =
      distance >= 2 &&
      distance <= DETECT_DISTANCE;

  // Detect a newly arriving vehicle
  if (nearVehicle && !vehicleDetected) {

    vehicleDetected = true;

    if (occupied < CAPACITY && !gateOpen) {

      occupied++;

      openGate();
    }
  }

  // Allow the next vehicle to be detected
  if (distance > CLEAR_DISTANCE) {

    vehicleDetected = false;
  }

  // Close the barrier after three seconds,
  // provided the sensor area is clear
  if (gateOpen &&
      millis() - gateOpenedAt >= 3000 &&
      distance > CLEAR_DISTANCE) {

    closeGate();
  }

  // Warning when parking is full
  if (occupied >= CAPACITY &&
      nearVehicle &&
      !gateOpen) {

    digitalWrite(BUZZER, HIGH);

  } else {

    digitalWrite(BUZZER, LOW);
  }

  updateLEDs();

  // Send data to Processing
  // Format: distance,occupied,capacity,gate

  Serial.print(distance, 1);
  Serial.print(",");

  Serial.print(occupied);
  Serial.print(",");

  Serial.print(CAPACITY);
  Serial.print(",");

  Serial.println(gateOpen ? 1 : 0);

  delay(60);
}
