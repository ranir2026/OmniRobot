# OmniRobot
A wheel-less, palm-sized rolling sphere robot, inspired by the Omnidroid from _The Incredibles_, that drives and steers by shifting an ESP32-controlled pendulum inside its 3D-printed shell.
## Overview
### Author
### System Architecture
![Block diagram: power, signal and mechanical links between the modules](docs/images/block-diagram.png)
### Movement
See movement design doc: [docs/movement.md](docs/movement.md)

### Constraints
## Parts
### Electronics
| Part | Function |
| :---: | :------- |
ESP32-WROOM-32 | Main controller. Reads the IMU, drives the motors and servos, and is controlled via Wi-Fi
2x N20 gear motor, 100:1, 6V | Drives one side of the shell and acts as the axle the pendulum hangs from.
DRV8833 dual H-bridge module | Turns the controller's PWM signals into motor current
GY-521 MPU-6050 | Accelerometer and gyroscope. Gives the internal pendulum's angle and angular rate to the controller.
1S LiPo, 3.7 V, ~500 mAh, rated ≥ 3 A continuous (≥ 6C), JST lead | Power supply. The high rating keeps motor and servo current peaks from sagging the voltage
TP4056 USB charge module, protected version w/ 6 pads (B+/B−/OUT+/OUT−) | Charges the battery over USB and cuts power if the cell is over-discharged or shorted
HT7833 3.3V regulator module | Powers the controller from the LiPo
MT3608 boost converter module | Steps the LiPo up to 5 V so the SG90 gets its full torque and speed
SG90 micro servo | Tilts the pendulum sideways to steer
Perfboard & female headers | Carrier board and allows the modules to plug in so you can swap them without desoldering

### Mechanical - 3D Printed Parts
| Part | Function |
| :---:| :------- |
| 2x Hemisphere | Rolling shell with ridges for traction|
| Equator joint | Twist-lock that connects the two halves of the shell together
| 2x Shell hub | One at each pole; joins the shell to a motor shaft
| Motor block | Holds both N20s back to back so their shafts form one axle. Printed as one piece so the motor pockets line up, and the pockets clamp the gearboxes, so no screws are needed |
| Pendulum frame | Hangs from the motor block and carries everything below it. Hangs on a front-to-back hinge pin so the servo can tilt it sideways |
| Battery cradle | Sits at the very bottom and holds the LiPo with a snap strap |
| Electronics tray | Snap-in pockets for the ESP32, DRV8833, TP4056 and regulator, plus a slot for the switch |
| IMU mount | Holds the MPU-6050 rigidly, with its axes lined up with the axle. Built into the tray or frame, because any wobble shows up as angle error |
| Servo mount, horn link and hinge pin | Fixes the servo to the motor block and links its arm to the pendulum frame, so turning the servo tilts the frame |
| Wire clips | Keep wires away from moving parts and take strain off the solder joints, especially the battery and motor leads |

## Getting Started
## License