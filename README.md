# Train Simulation with Fortran and Python

A simple rail transit simulation built with Fortran for the simulation engine and Python for visualization and analysis. The project demonstrates how high-performance scientific computing can be integrated with modern Python workflows using F2PY.

## Overview

This project simulates the motion of a train traveling through a rail network consisting of:

- Multiple stations
- Station dwell times
- Acceleration and braking dynamics
- Track-dependent speed limits
- State-based train operations

The simulation engine is implemented in Fortran and exposed to Python through NumPy's F2PY interface.

Current train states include:

| State | Description |
|---------|---------|
| 0 | Accelerating |
| 1 | Cruising |
| 2 | Braking |
| 3 | Dwelling at Station |
| 4 | Finished Route |

The project serves as an introduction to:

- Transportation simulation
- Scientific computing with Fortran
- Python–Fortran interoperability
- Event-driven system modeling
- Operations research and transportation analytics

---

# Simulation Model

The train evolves according to basic kinematic equations.

Position update:

$$
x_{t+\Delta t}
=
x_t
+
v_t \Delta t
$$

Velocity update:

$$
v_{t+\Delta t}
=
v_t
+
a_t \Delta t
$$

where

- $x_t$ = train position
- $v_t$ = train velocity
- $a_t$ = train acceleration
- $\Delta t$ = simulation timestep

---

## Braking Distance

To determine when the train should begin slowing down before reaching a station, the simulation computes

$$
d_{\text{brake}}
=
\frac{v^2}{2b}
$$

where

- $v$ = current speed
- $b$ = braking rate

When the remaining distance to the next station becomes less than the required braking distance, the train transitions into the braking state.

---

## Station Logic

Each station is represented by a position along the track:

python stations = [500, 1200, 2000] 

When a train reaches a station:

1. Velocity is set to zero.
2. The train enters the dwell state.
3. A countdown timer is initiated.
4. After the dwell period expires, the train resumes acceleration.

---

## Speed Limit Segments

Track segments can enforce different speed limits.

Example:

python segment_starts = [0, 600, 1200, 1800]  segment_speeds = [     25,     15,     30,     10 ] 

This allows the simulation to represent:

- Urban slow zones
- Curves
- Tunnels
- Station approaches
- High-speed sections

---

# Example Results

## Position Over Time

The train accelerates from rest, stops at each station, and ultimately completes the route.

markdown ![Position](plots/train_position_over_time.png) 

### Interpretation

The flat regions correspond to station dwell times.

The slope of the curve represents train velocity:

$$
\frac{dx}{dt}
=
v(t)
$$

Steeper slopes indicate higher speeds.

---

## Speed vs. Track Speed Limit

markdown ![Speed](plots/train_v_track_speed_limit.png) 

### Interpretation

The train accelerates until constrained by either:

- A station stop
- A speed restriction

The dashed line represents the allowable track speed.

The solid line shows the realized train speed.

---

## Acceleration Profile

markdown ![Acceleration](plots/train_accel_over_time.png) 

### Interpretation

Positive acceleration corresponds to train propulsion:

$$
a > 0
$$

Negative acceleration corresponds to braking:

$$
a < 0
$$

Zero acceleration corresponds to:

- Cruising
- Station dwell periods

---

## Operating State

markdown ![State](plots/train_operating_state.png) 

### Interpretation

The train transitions through a finite-state operational process:

text ACCELERATE     ↓ CRUISE     ↓ BRAKE     ↓ DWELL     ↓ ACCELERATE 

This event-driven structure provides a foundation for more sophisticated transportation simulations.

---

# Project Structure

text train-f2py/ │ ├── train_core.f90 ├── run.py ├── README.md │ ├── images/ │   ├── train_position.png │   ├── train_speed.png │   ├── train_acceleration.png │   └── train_state.png │ └── .venv/ 

---

# Installation

## 1. Clone Repository

bash git clone https://github.com/USERNAME/train-f2py.git  cd train-f2py 

---

## 2. Create Virtual Environment

bash python -m venv .venv  source .venv/bin/activate 

---

## 3. Install Python Dependencies

bash pip install numpy matplotlib pandas 

---

## 4. Install Fortran Compiler

### macOS

bash brew install gcc 

Verify installation:

bash gfortran --version 

---

## 5. Install F2PY Build Tools

Python 3.12+ requires Meson.

bash pip install meson ninja 

---

# Compile Fortran Module

bash python -m numpy.f2py \     -c train_core.f90 \     -m train_core 

Successful compilation creates a Python extension module.

Example:

text train_core.cpython-312-darwin.so 

---

# Run Simulation

bash python run.py 

This generates:

- Position plot
- Speed plot
- Acceleration plot
- State plot

---

# Why Fortran?

Although Python is excellent for visualization and experimentation, simulation workloads often involve:

- Large loops
- Numerical integration
- Scientific computing kernels

Fortran remains one of the fastest languages for numerical computing.

Using F2PY allows us to:

text Fortran → Simulation Engine  Python → Analysis + Visualization 

Combining both languages provides the performance of compiled code with the flexibility of Python.

---

# Future Extensions

## Transportation Features

- Multiple trains
- Track occupancy constraints
- Signaling systems
- Headway control
- Passenger arrivals
- Passenger boarding and alighting
- Schedule adherence metrics
- Delay propagation

---

## Operations Research Features

- Train dispatch optimization
- Capacity analysis
- Network flow modeling
- Queueing systems
- Dynamic scheduling
- Resource allocation

---

## Stochastic Modeling

- Random delays
- Equipment failures
- Passenger demand uncertainty
- Monte Carlo simulation
- Reliability analysis

---

## Advanced Simulation

- Multiple routes
- Junctions and switches
- Subway networks
- Freight rail systems
- Real GIS-based rail networks

---

# Long-Term Goal

This project is intended as a stepping stone toward building a transportation systems simulator capable of supporting:

- Operations research experiments
- Transportation analytics
- Scheduling optimization
- Capacity planning
- Reinforcement learning for dispatching
- Digital twin modeling of rail networks

The combination of Fortran performance and Python flexibility provides a scalable foundation for these future developments.