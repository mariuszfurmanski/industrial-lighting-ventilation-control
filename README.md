
# Industrial Lighting and Ventilation Control

A PLC-based control system for automated lighting and ventilation management in an industrial production hall.

The project was developed at Poznan University of Technology in 2026 as part of the Industrial Controllers course.

The system was implemented using B&R Automation Studio and Structured Text (ST), with an HMI interface for monitoring and operator control.

<p align="center">
  <img src="images/system-overview.png" width="800" alt="Industrial hall visualization">
</p>

## Key Features

- Automatic and manual operating modes
- Presence-based lighting and ventilation control
- Ambient light monitoring
- Two-speed fan control based on temperature
- Lighting control with hysteresis
- Off-delay timers (TOF)
- Fan speed interlocking
- STOP priority logic
- HMI monitoring and manual control

## System Architecture

The control system includes:

- B&R PLC
- PIR presence sensor
- Ambient light sensor
- Temperature sensor
- Two-speed ventilation fan
- Lighting fixtures
- Manual control buttons
- Operating mode selector
- STOP input
- HMI interface

### System Diagram

```mermaid
flowchart LR
    subgraph Inputs
        A[PIR Presence Sensor]
        B[Ambient Light Sensor]
        C[Temperature Sensor]
        D[Mode Selector]
        E[Manual Control Buttons]
        F[STOP Input]
    end

    subgraph Controller
        G[B&R PLC]
    end

    subgraph Outputs
        H[Lighting]
        I[Fan Speed 1]
        J[Fan Speed 2]
    end

    A --> G
    B --> G
    C --> G
    D --> G
    E --> G
    F --> G

    G --> H
    G --> I
    G --> J

    G <--> K[HMI Interface]
```

## Control Logic

### Automatic Mode

The PLC processes sensor signals and controls lighting and ventilation according to the current environmental conditions and detected presence.

| Parameter | Value |
|---|---|
| Lighting activation threshold | Below 3.0 |
| Lighting deactivation threshold | Above 5.0 |
| Fan speed 1 threshold | 25°C |
| Fan speed 2 threshold | 30°C |
| Lighting off-delay | 5 s |
| Ventilation off-delay | 10 s |

Lighting hysteresis prevents repeated switching near the threshold values.

Off-delay timers maintain lighting and ventilation for a defined period after presence is no longer detected.

### Manual Mode

The operator can directly control:

- Lighting
- Fan speed 1
- Fan speed 2

A software interlock prevents simultaneous activation of both fan speeds.

### STOP Logic

The STOP input has priority over automatic and manual control.

When activated, the control logic disables all actuator outputs and resets manual control commands.

This functionality was implemented and evaluated in simulation and does not represent a certified safety system.

## HMI and Visualization

The HMI interface provides real-time monitoring of system states, sensor values and actuator outputs.

It also enables manual control and switching between automatic and manual operating modes.

The visualization was accessed using VNC.

<p align="center">
  <img src="images/hmi-overview.png" width="850" alt="HMI control interface">
</p>

## Simulation and Testing

The system was tested in a simulated environment using B&R Automation Studio.

The functional tests included:

- Presence detection
- Automatic lighting control
- Temperature-based fan speed selection
- Lighting hysteresis
- Off-delay timer operation
- Automatic and manual mode switching
- Fan speed interlocking
- STOP logic operation


### Demonstration Video

The video demonstrates the operation of the PLC control
system, including the HMI interface and control logic.

[![Watch the demonstration](https://img.youtube.com/vi/UJaOZVxxkjs/0.jpg)](https://www.youtube.com/watch?v=UJaOZVxxkjs)

[Watch on YouTube](https://www.youtube.com/watch?v=UJaOZVxxkjs)


## PLC Source Code

The control logic was implemented in Structured Text (ST)
using B&R Automation Studio.

The source code includes automatic and manual operating
modes, lighting hysteresis, off-delay timers, fan speed
interlocking, STOP logic and HMI signal processing.

- [PLC source code (ST)](plc/main.st)

The published file contains the cyclic control program
extracted from the original project documentation.
It does not include the complete Automation Studio
project configuration.


## My Contribution

As part of a two-person engineering team, I was responsible for:

- Development of the control system concept
- PLC selection
- Sensor and actuator selection
- Preparation of the system diagram
- PLC programming in Structured Text
- Implementation of automatic and manual operating modes
- Implementation of timers and interlocks
- Implementation of STOP priority logic
- HMI design and configuration
- B&R Automation Studio configuration
- System simulation and functional testing
- Preparation of technical documentation
- Preparation of the demonstration video

## Project Results

A functional PLC control system was developed and tested in a simulated industrial environment.

The project demonstrated automated lighting and ventilation control, manual operation, sensor-based decision-making and software interlocking.

## Technologies

- B&R Automation Studio
- PLC Programming
- Structured Text (ST)
- IEC 61131-3
- ArSim
- HMI
- VNC
- Industrial Automation

## Project Information

| | |
|---|---|
| University | Poznan University of Technology |
| Field of study | Mechatronics |
| Course | Industrial Controllers |
| Academic year | 2025/2026 |
| Year | 2026 |
| Project type | Two-person team project |
| Status | Completed and tested in simulation |


## Documentation

The original technical report includes the system concept,
component selection, PLC programming, HMI visualization
and simulation results.

- [Technical report (PDF, Polish)](documentation/project-report.pdf)
