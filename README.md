# Smart-Automated-Parking-System
Arduino-based automated parking management system with a real-time Processing dashboard. 


## Project Overview

The Smart Automated Parking Management System is an
Arduino-based robotics and automation project designed
to simulate an intelligent parking facility.

The system uses an ultrasonic sensor to detect approaching
vehicles, a servo motor to control an automated parking
barrier, and LED indicators to communicate parking
availability.

A graphical dashboard developed using Processing provides
real-time visualisation of parking occupancy, available
parking spaces, vehicle distance and barrier status.

## Project Objectives

- Develop an automated vehicle detection system.
- Implement servo-controlled parking access.
- Monitor parking occupancy in real time.
- Prevent vehicle entry when maximum capacity is reached.
- Establish serial communication between Arduino and Processing.
- Develop a graphical monitoring interface.
- Demonstrate practical robotics and embedded programming skills.

## Video Demonstration

[Watch the Project Demonstration on YouTube](https://youtu.be/D5Aw8ImAgsc) 


## Project Images

### Complete Hardware Setup

![Complete Setup](<img width="5712" height="4284" alt="Setup" src="https://github.com/user-attachments/assets/aae70f6c-b129-4541-bcdf-6b871f899dd4" />
)

### Circuit Connections

![Circuit Connections](<img width="4284" height="5712" alt="Circuit Connection 1" src="https://github.com/user-attachments/assets/1120e44c-a9cd-4235-935e-ad828bf4295b" />
) <img width="5712" height="4284" alt="Circuit Connection 2" src="https://github.com/user-attachments/assets/a3d86834-d97c-43f7-ac19-a8c84468e550" />





## System Features

- Automatic ultrasonic vehicle detection.
- Automated servo-controlled parking barrier.
- Maximum capacity of five vehicles.
- Real-time parking occupancy monitoring.
- Red, yellow and green LED status indicators.
- Audible warning when parking is full.
- Push-button vehicle exit simulation.
- Button debouncing.
- Duplicate vehicle detection prevention.
- Real-time Processing dashboard.
- Serial communication at 9600 baud.

## Hardware Components

| Component | Quantity |
|---|---|
| Arduino UNO R3 | 1 |
| HC-SR04 Ultrasonic Sensor | 1 |
| SG90 Servo Motor | 1 |
| Red LED | 1 |
| Yellow LED | 1 |
| Green LED | 1 |
| 220Ω or 330Ω Resistors | 3 |
| Active Buzzer | 1 |
| Push Button | 1 |
| Breadboard | 1 |
| Jumper Wires | As required |
| USB Cable | 1 |

## Software and Technologies

- Arduino IDE
- Processing
- C++
- Java
- Arduino Servo Library
- Processing Serial Library
- Embedded Systems
- Sensor Integration
- Serial Communication
- Human-Machine Interface (HMI)

## Arduino Pin Configuration

| Component | Arduino Pin |
|---|---|
| Ultrasonic Trigger | D2 |
| Ultrasonic Echo | D3 |
| Red LED | D4 |
| Yellow LED | D5 |
| Green LED | D6 |
| Exit Push Button | D7 |
| Active Buzzer | D8 |
| Servo Signal | D9 |

## System Operation

1. The ultrasonic sensor continuously measures the
   distance of approaching objects.

2. When a vehicle is detected within 10 cm, the system
   checks whether parking space is available.

3. If parking is available, the servo motor opens the
   barrier and the occupied parking count increases.

4. The yellow LED illuminates while the barrier is open.

5. Once the sensor area is clear and the minimum
   opening period has elapsed, the barrier closes.

6. When all five parking spaces are occupied, the red
   LED illuminates.

7. If another vehicle approaches while parking is full,
   the buzzer activates and the barrier remains closed.

8. Pressing the exit button decreases the occupied
   parking count.

9. All system information is transmitted to the
   Processing dashboard in real time.

## LED Status Indicators

| LED | System Status |
|---|---|
| Green | Parking available and barrier closed |
| Yellow | Parking barrier open |
| Red | Maximum parking capacity reached |

## Processing Dashboard

The graphical dashboard displays:

- Total parking capacity.
- Occupied parking spaces.
- Available parking spaces.
- Parking utilisation percentage.
- Vehicle distance in centimetres.
- Barrier status.
- Parking availability status.
- Serial connection status.
- Graphical representation of parking occupancy.

## Serial Communication

The Arduino communicates with Processing using a
serial connection at 9600 baud.

The transmitted data follows this format:

Distance,Occupied,Capacity,BarrierStatus

Example:

16.9,5,5,0

This represents:

- Vehicle distance: 16.9 cm
- Occupied spaces: 5
- Total capacity: 5
- Barrier status: Closed

A barrier status of 1 represents an open barrier,
while 0 represents a closed barrier.


## Installation and Usage

### Arduino

1. Connect the hardware according to the pin configuration.
2. Connect the Arduino UNO to the computer using USB.
3. Open Arduino/SmartParking/SmartParking.ino.
4. Select Arduino UNO as the board.
5. Select the appropriate serial port.
6. Verify and upload the program.
7. Open the Serial Monitor at 9600 baud to test the system.

### Processing

1. Install and open Processing in Java Mode.
2. Close the Arduino Serial Monitor.
3. Open Processing/SmartParkingDashboard/SmartParkingDashboard.pde.
4. Update the serial port in the code if required.
5. Ensure that the baud rate is set to 9600.
6. Run the Processing application.
7. Monitor the parking system in real time.

## System Testing

| Test | Expected Result |
|---|---|
| Vehicle detection | Ultrasonic sensor detects approaching vehicle |
| Vehicle entry | Barrier opens and occupancy increases |
| Duplicate detection | Vehicle is not counted repeatedly |
| Barrier closure | Barrier closes after the sensor area clears |
| Maximum capacity | Occupancy is limited to five vehicles |
| Access denied | Barrier remains closed and buzzer activates |
| Vehicle exit | Occupancy decreases when button is pressed |
| Dashboard communication | Live system information is displayed |

## Project Limitations

- The system is a tabletop educational prototype.
- Vehicle occupancy is estimated using a single ultrasonic sensor.
- Vehicle departures are simulated using a push button.
- Parking occupancy resets when the Arduino restarts.
- Individual parking spaces are not independently monitored.
- The prototype is not intended to control a real parking barrier.

## Future Improvements

- RFID or keypad-based access control.
- Individual parking bay sensors.
- Automatic vehicle exit detection.
- LCD-based parking availability display.
- Vehicle entry and exit timestamps.
- CSV data logging.
- Database integration.
- Wireless monitoring using IoT technology.

## Skills Demonstrated

- Embedded systems programming.
- Robotics and automation.
- Hardware and software integration.
- Sensor data acquisition.
- Actuator control.
- Conditional logic.
- Serial communication.
- Graphical user interface development.
- System testing and troubleshooting.
- Technical documentation.

## Acknowledgements
This project was completed as part of my personal Arduino and robotics learning activities.

## Project Status
Completed — December 2026.
