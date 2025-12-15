
---

# Simulink–Simscape Simulation of a Two-Degree-of-Freedom Gimbal with Double Active Control

This repository contains a **MATLAB / Simulink / Simscape Multibody** implementation of a **two-degree-of-freedom (2-DOF) yaw–pitch gimbal system** controlled using a **Double Active Controller (DAC)**.
The project investigates **axis coupling, modeling uncertainty, and disturbance rejection**, and compares the DAC performance with a **PID controller**.

The work was developed as part of a **Mechatronics Engineering coursework** at **Ain Shams University**.

---

## Documentation

The complete theoretical background, modeling, controller design, and simulation analysis are provided in:

* **Final Report (PDF)**
  `Simulink-Simscape Simulation of a two degree gimbal mechanism with a double active controller.pdf`

* **Editable Report (DOC)**
  `Simulink-Simscape Simulation of a two degree gimbal mechanism with a double active controller.doc`

* **Editable Presentation (pptx)**
`MSD-Progress-2.pptx`

---

## Repository Structure

```text
├── README.md
├── Simulink-Simscape Simulation of a two degree gimbal mechanism with a double active controller.pdf
├── Simulink-Simscape Simulation of a two degree gimbal mechanism with a double active controller.doc
│
├── Media/
│   ├── *.png        (block diagrams, plots, results)
│   ├── *.mp4 / *.avi (gimbal animations)
│
├── CAD/
│   └── Components/ (SolidWorks parts and assemblies)
│
├── Master Modified Gimbal Assembly/
│   ├── *.slx
│   ├── *.xml
│   ├── *_DataFile.m
│   └── *.STEP
│
└── Master Gimbal Simulation/
    ├── Gimbal_Assembly.slx
    ├── Gimbal_Assembly_v02–v07.slx
    ├── Double_Active_Controller.slx
    ├── Double_Active_Controller_v02.slx
    ├── ISMC.slx
    ├── *.m / *.mlx
    └── slprj/ (auto-generated)
```

---

## Project Objectives

* Model a **2-DOF yaw–pitch gimbal** using Simscape Multibody
* Implement a **Double Active Control** strategy
* Suppress **mutual axis coupling**
* Handle **model uncertainty and external disturbances**
* Compare DAC performance with a **PID controller**
* Validate performance through **trajectory tracking**

---

## Control Architecture

### Double Active Controller

The controller consists of two cascaded compensators:

**Inner Loop Compensator**

* Suppresses mutual interference between yaw and pitch axes
* Cancels coupling disturbances using experimentally identified transfer functions

**Outer Loop Compensator**

* Designed using **H∞ robust control**
* Compensates for modeling uncertainty, disturbances, and inner-loop effects

Controller models:

* `Double_Active_Controller.slx`
* `Double_Active_Controller_v02.slx`

---

## Gimbal Modeling

### Mechanical Design

* Designed in **SolidWorks**
* Lightweight aluminum structure
* Payload capacity: **3.5–5 kg**
* Bearings, shafts, and plates modeled explicitly

### Dynamic Modeling

* Three reference frames: Base (A), Yaw (B), Pitch (C)
* Dynamics derived using **Newton–Euler formulation**
* Inertia matrices extracted from CAD
* Symbolic modeling performed in MATLAB

### Simscape Multibody Model

* CAD exported using **Simscape Multibody Link**
* Imported using `smimport`
* Joint configuration:

  * Motion actuation enabled
  * Automatic torque computation
  * Joint angle sensing enabled
* Signal conversion via Simulink–PS and PS–Simulink blocks

---

## Block Diagram Overview

### Overall System Flow

```
Reference Trajectory
        ↓
Double Active Controller
        ↓
Simulink–PS Converter
        ↓
Simscape Multibody Gimbal
        ↓
PS–Simulink Converter
        ↓
Yaw–Pitch Output / XY Trajectory
```

---

### Double Active Controller Architecture

![Double Active Controller Block Diagram](Media/Double_Active_Controller_01.png)

![Double Active Controller Detailed View](Media/Double_Active_Controller_02.png)

---

### Simscape Multibody Gimbal Model

![Simscape Gimbal Model](Media/1.png)

![Simscape Gimbal Model – Detailed](Media/2.png)

---

### Reference and Output Trajectory

**Circular Reference vs Actual Output**

![Circular Trajectory](Media/circule_plot.png)

![Trajectory Comparison](Media/circule_plot_2.png)

---

### Controller Performance Comparison

**Double Active Controller (Without Gain Tuning)**
![Without Gain](Media/without gain.png)

**PID Controller**
![PID Controller Response](Media/pid_1.png)

---

## Simulation Setup

* Simulation duration: **60 seconds**
* Reference trajectory: **Circular path in yaw–pitch space**
* Outputs:

  * Individual yaw and pitch tracking
  * XY trajectory comparison
* Metrics:

  * Tracking error
  * Phase lag
  * Stability and robustness

---

## How to Run the Simulation

### Requirements

* MATLAB (R2020a or newer recommended)
* Simulink
* Simscape
* Simscape Multibody
* SolidWorks (optional, for CAD editing)

### Steps

1. Open MATLAB
2. Set the repository root as the working directory
3. Open the main model:

   ```
   Master Gimbal Simulation/Gimbal_Assembly.slx
   ```
4. (Optional) Open the controller:

   ```
   Master Gimbal Simulation/Double_Active_Controller.slx
   ```
5. Run the simulation

Results can be viewed using Scope blocks and the figures in `Media/`.

---

## Results Summary

* The Double Active Controller reduces axis coupling effects
* Gain tuning improves amplitude tracking but introduces phase lag
* The PID controller shows better tracking performance in this simulation
* Literature results indicate DAC provides superior robustness in real systems

---

## References

1. Lee, D.-H.; Tran, D.-Q.; Kim, Y.-B.; Chakir, S.
   *A Robust Double Active Control System Design for Disturbance Suppression of a Two-Axis Gimbal System.*
   Electronics, 2020.

2. Kennedy, P. J.; Kennedy, R. L.
   *Direct versus indirect line-of-sight (LOS) stabilization.*
   IEEE Transactions on Control Systems Technology, 2003.

---

## Author

**Anas Mohamed Ali Hassen Gouda**
Mechanical Engineering – Mechatronics
Ain Shams University, Cairo, Egypt
Email: [2201780@eng.asu.edu.eg](mailto:2201780@eng.asu.edu.eg)

---

## Notes

* `slprj/` folders are auto-generated by Simulink and may be safely deleted
* Intended for academic and educational use
* Simulation results may vary with solver and MATLAB version

---