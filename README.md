# RTL-to-GDS Implementation of Low-Power Configurable Multi-Clock Digital System

A complete ASIC implementation of a **low-power configurable multi-clock digital system**, designed from **RTL to GDSII**. The project demonstrates the complete digital IC design flow including RTL design, verification, synthesis, static timing analysis, formal verification, and physical implementation.

---

## 📖 Project Overview

This system receives commands through a UART interface and performs various operations such as:

- Register File Read
- Register File Write
- ALU Operations
- Clock Management
- Data Synchronization between multiple clock domains

The system employs **asynchronous FIFOs** and **synchronizers** to safely transfer data across different clock domains while minimizing power consumption using **clock gating** techniques.

---

## 🏗️ System Architecture

<img width="1179" height="577" alt="1760458005632 (1)" src="https://github.com/user-attachments/assets/3cefbe61-cf2b-4584-937a-a6e95570a3fd" />

---

## ✨ Features

- Multi-clock digital system
- UART-based command interface
- Configurable Register File
- ALU for arithmetic and logical operations
- Asynchronous FIFO
- Clock Divider
- Clock Gating
- Clock Domain Crossing (CDC)
- Synchronizers
- Low Power Design Techniques

---

## 🧩 RTL Modules

The project includes the following RTL modules:

- UART Receiver
- UART Transmitter
- Register File
- Arithmetic Logic Unit (ALU)
- Asynchronous FIFO
- Clock Divider
- Clock Gating Cell
- Bit Synchronizer
- Pulse Synchronizer
- Main Controller

---

## 🛠️ Design Flow

The project follows the complete ASIC flow.

### 1. RTL Design

- Verilog HDL implementation
- Modular architecture
- Parameterized design

---

### 2. Functional Verification

- Self-checking Testbench
- ModelSim / QuestaSim Simulation
- Functional validation of all RTL modules

---

### 3. Logic Synthesis

Performed using:

- Synopsys Design Compiler

Tasks performed:

- Timing Constraints
- Area Optimization
- Power Optimization
- Synthesis TCL Scripts

---

### 4. Static Timing Analysis (STA)

- Setup Analysis
- Hold Analysis
- Timing Closure
- Timing Optimization

---

### 5. Formal Verification

Performed using:

- Synopsys Formality

Verified:

- RTL ↔ Synthesized Netlist Equivalence

---


### 6. Design for Test (DFT)

Implemented Design-for-Testability (DFT) techniques to improve manufacturing testability of the design.

Tasks performed:

- Scan Chain Insertion
- Scan Flip-Flop Replacement
- DFT Rule Checking (DRC)
- Scan Connectivity Verification
- Post-DFT Functional Verification
- Scan-Ready Netlist Generation

### DFT Flow

1. Inserted scan chains into the synthesized design.
2. Verified scan connectivity and DFT rules.
3. Generated a post-DFT netlist.
4. Performed formal equivalence checking between the synthesized and post-DFT netlists.
5. Verified post-DFT functionality using simulation.

---

### 7. Physical Design (RTL-to-GDSII)

Completed physical implementation including:

- Floorplanning
- Power Planning
- Placement
- Clock Tree Synthesis (CTS)
- Routing
- DRC Checking
- LVS Checking
- Post-Layout Verification
- GDSII Generation

---

## 🖥️ Physical Design Result

<img width="1179" height="801" alt="1760458006972" src="https://github.com/user-attachments/assets/74759f2a-9cdf-4cba-9f74-61a63ed163a0" />

---

## 📊 Tools Used

| Category | Tool |
|-----------|------|
| RTL Design | Verilog HDL |
| Simulation | QuestaSim / ModelSim |
| Synthesis | Synopsys Design Compiler |
| Formal Verification | Synopsys Formality |
| Physical Design | Cadence SoC Encounter |
| STA | PrimeTime *(or tool used)* |
| Scripting | TCL |

---

## 📂 Repository Structure

```
rtl/
tb/
syn/
dft/
pnr/
```

---

## 🚀 Skills Demonstrated

- RTL Design
- ASIC Design Flow
- Logic Synthesis
- Static Timing Analysis (STA)
- Formal Verification
- Design For Testing (DFT)
- Physical Design
- Clock Domain Crossing (CDC)
- Clock Gating
- Low Power Design
- Multi-Clock Design
- Verilog HDL
- TCL Scripting

---

## 👨‍💻 Author

**Mohammed Hussein Fahim**

Digital IC Design Engineer

- LinkedIn: https://linkedin.com/in/mohammedhusseinfahim
- GitHub: https://github.com/mohammeddhussein
