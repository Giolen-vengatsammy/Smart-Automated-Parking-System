
import processing.serial.*;

Serial myPort;

// Parking information
float distance = -1;

int occupied = 0;
int capacity = 5;
int gateStatus = 0;

boolean connected = false;
int lastDataTime = 0;

// Change this to your Arduino port index
int portIndex = 0;

void setup() {

  size(1000, 700);

  smooth();

  textFont(createFont("Arial", 18));

  // Display available serial ports
  printArray(Serial.list());

  if (Serial.list().length > portIndex) {

    myPort = new Serial(this, "COM3", 9600);
      
    myPort.clear();
    myPort.bufferUntil('\n');
  }
}

void draw() {

  background(15, 23, 42);

  connected =
    lastDataTime > 0 &&
    millis() - lastDataTime < 3000;

  drawHeader();
  drawStatistics();
  drawParkingSpaces();
  drawProgressBar();
  drawSystemStatus();
}

void drawHeader() {

  fill(255);
  textAlign(LEFT);

  textSize(36);
  text("SMART PARK", 40, 55);

  textSize(17);
  fill(148, 163, 184);

  text(
    "Intelligent Parking Management System",
    40, 85
  );

  if (connected) {
    fill(34, 197, 94);
  } else {
    fill(239, 68, 68);
  }

  noStroke();
  ellipse(825, 49, 13, 13);

  textSize(16);

  text(
    connected ? "ONLINE" : "OFFLINE",
    840, 55
  );
}

void drawStatistics() {

  drawCard(
    40, 115, 290, 105,
    "TOTAL CAPACITY",
    str(capacity),
    color(255)
  );

  drawCard(
    355, 115, 290, 105,
    "OCCUPIED",
    str(occupied),
    color(251, 146, 60)
  );

  drawCard(
    670, 115, 290, 105,
    "AVAILABLE",
    str(capacity - occupied),
    color(34, 197, 94)
  );
}

void drawCard(
  int x, int y, int w, int h,
  String label, String value,
  color valueColor
) {

  noStroke();
  fill(30, 41, 59);

  rect(x, y, w, h, 12);

  textAlign(LEFT);
  textSize(15);

  fill(148, 163, 184);
  text(label, x + 20, y + 28);

  fill(valueColor);
  textSize(38);

  text(value, x + 20, y + 78);
}

void drawParkingSpaces() {

  fill(255);
  textSize(20);
  textAlign(LEFT);

  text("PARKING OVERVIEW", 40, 260);

  for (int i = 0; i < capacity; i++) {

    int x = 40 + i * 186;
    int y = 280;

    boolean taken = i < occupied;

    if (taken) {
      fill(65, 43, 35);
      stroke(251, 146, 60);
    } else {
      fill(20, 60, 45);
      stroke(34, 197, 94);
    }

    strokeWeight(2);

    rect(x, y, 176, 150, 10);

    noStroke();
    textAlign(CENTER);

    fill(255);
    textSize(16);

    text("P" + (i + 1), x + 88, y + 25);

    if (taken) {

      drawCar(x + 58, y + 38);

      fill(251, 146, 60);
      textSize(13);

      text("OCCUPIED", x + 88, y + 137);

    } else {

      fill(34, 197, 94);
      textSize(48);

      text("P", x + 88, y + 95);

      textSize(13);

      text("AVAILABLE", x + 88, y + 137);
    }
  }
}

void drawCar(int x, int y) {

  noStroke();

  // Car body
  fill(251, 146, 60);
  rect(x, y, 60, 80, 15);

  // Windows
  fill(30, 41, 59);
  rect(x + 8, y + 13, 44, 17, 5);
  rect(x + 8, y + 51, 44, 15, 5);

  // Wheels
  fill(10, 15, 25);

  rect(x - 4, y + 10, 8, 18, 3);
  rect(x + 56, y + 10, 8, 18, 3);

  rect(x - 4, y + 52, 8, 18, 3);
  rect(x + 56, y + 52, 8, 18, 3);
}

void drawProgressBar() {

  float utilisation =
    occupied * 100.0 / capacity;

  textAlign(LEFT);
  textSize(17);

  fill(255);
  text("Parking utilisation", 40, 465);

  textAlign(RIGHT);

  text(
    nf(utilisation, 0, 0) + "%",
    960, 465
  );

  noStroke();

  fill(51, 65, 85);
  rect(40, 480, 920, 15, 8);

  if (occupied >= capacity) {
    fill(239, 68, 68);
  } else {
    fill(34, 197, 94);
  }

  rect(
    40, 480,
    920 * utilisation / 100.0,
    15, 8
  );
}

void drawSystemStatus() {

  String distanceText =
    distance < 0
    ? "No reading"
    : nf(distance, 0, 1) + " cm";

  drawCard(
    40, 520, 290, 105,
    "VEHICLE DISTANCE",
    distanceText,
    color(255)
  );

  drawCard(
    355, 520, 290, 105,
    "BARRIER STATUS",
    gateStatus == 1 ? "OPEN" : "CLOSED",
    gateStatus == 1
    ? color(250, 204, 21)
    : color(148, 163, 184)
  );

  drawCard(
    670, 520, 290, 105,
    "PARKING STATUS",
    occupied >= capacity
    ? "FULL" : "READY",
    occupied >= capacity
    ? color(239, 68, 68)
    : color(34, 197, 94)
  );

  fill(148, 163, 184);
  textAlign(CENTER);
  textSize(14);

  text(
    "Arduino UNO | Real-Time Serial Monitoring",
    width / 2, 670
  );
}

void serialEvent(Serial port) {

  String incoming =
    port.readStringUntil('\n');

  if (incoming == null) {
    return;
  }

  incoming = trim(incoming);

  String[] values = split(incoming, ',');

  if (values.length == 4) {

    try {

      float newDistance =
        Float.parseFloat(values[0]);

      int newOccupied =
        Integer.parseInt(values[1]);

      int newCapacity =
        Integer.parseInt(values[2]);

      int newGate =
        Integer.parseInt(values[3]);

      if (newCapacity == 5 &&
          newOccupied >= 0 &&
          newOccupied <= newCapacity &&
          (newGate == 0 || newGate == 1)) {

        distance = newDistance;
        occupied = newOccupied;
        capacity = newCapacity;
        gateStatus = newGate;

        lastDataTime = millis();
      }

    } catch (Exception e) {

      println("Invalid serial data");
    }
  }
}
