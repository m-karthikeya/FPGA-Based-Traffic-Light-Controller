# FPGA-Based Traffic Light Controller

**Developer:** [m-karthikeya](https://github.com/m-karthikeya)

## Overview
This repository contains a complete, synthesizable Verilog RTL implementation of a 4-way intersection Traffic Light Controller. The project bridges the gap between digital logic theory and practical hardware implementation, utilizing a deterministic Finite State Machine (FSM) to ensure safe state transitions and timing.

## Problem Statement
Uncoordinated traffic signals lead to collisions. This digital hardware design automates the light switching sequence, guaranteeing at the hardware level that conflicting directions (North-South and East-West) never receive a green light simultaneously.

## VLSI & Digital Design Concepts Used
* **Finite State Machine (FSM):** Implemented a synchronous Moore FSM for deterministic sequential logic flow.
* **Clock Division:** Designed a synchronous counter to divide the high-frequency system clock down to human-readable state durations.
* **RTL Design & Verification:** Wrote synthesizable Verilog hardware logic and verified it with an exhaustive, self-checking testbench.

## Architecture & FSM Design
The system relies on a parameterized clock divider, a state timer, and a 4-state FSM. 

**State Sequence:**
1. State 00: North-South GREEN / East-West RED
2. State 01: North-South YELLOW / East-West RED
3. State 10: North-South RED / East-West GREEN
4. State 11: North-South RED / East-West YELLOW

## Tools & Tech Stack
* **Hardware Description Language:** Verilog (IEEE 1364)
* **Compiler / Simulator:** Icarus Verilog (iverilog)
* **Waveform Viewer:** GTKWave

## Folder Structure

```text
FPGA-Based-Traffic-Light-Controller/
├── hardware_logic/
│   └── traffic_light_controller.v
├── testbenches/
│   └── tb_traffic_light_controller.v
├── images/
│   ├── terminal_output.png
│   └── gtkwave_waveforms.png
├── .gitignore
└── README.md

```

## Visual Showcase

### 1. Behavioral Terminal Output
This simulation log proves the high-level FSM transitions over time, capturing the exact outputs driven by the hardware logic.

![Behavioral Terminal Output](images/terminal_output.png)

### 2. RTL Waveform Verification
The timing diagram below demonstrates the low-level synchronous behavior of the state registers, timers, and output combinational logic.

![RTL Waveform Verification](images/gtkwave_waveforms.png)

## Prerequisites & Installation

Before running the simulation, ensure you have the required open-source tools installed on your system.

* **Windows:** Download and install the pre-compiled binaries from [bleyer.org/icarus](https://www.google.com/search?q=https://bleyer.org/icarus/). Ensure both "Icarus Verilog" and "GTKWave" are checked during installation and added to your system PATH.
* **Linux (Debian/Ubuntu):**
```bash
sudo apt-get update
sudo apt-get install iverilog gtkwave

```


* **macOS:**
```bash
brew install icarus-verilog gtkwave

```



## How to Run the Simulation Locally

Once the tools are installed, open your terminal, navigate to the root directory of this repository, and execute the following commands:

1. **Compile the RTL and Testbench:**
```bash
iverilog -o simulation/traffic_sim.vvp hardware_logic/traffic_light_controller.v testbenches/tb_traffic_light_controller.v

```


2. **Run the Simulation:**
```bash
vvp simulation/traffic_sim.vvp

```


3. **View the Waveform:**
```bash
gtkwave waveforms/waveform.vcd

```



