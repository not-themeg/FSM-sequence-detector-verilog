# High-Speed Data Stream Integrity Monitor (Verilog HDL)

## 📌 Project Overview
This project implements a hardware-level **Sequence Detector** designed to identify a specific synchronization pattern (`1011`) within a continuous high-speed bitstream. 

## ⚙️ Technical Architecture
I implemented and compared two distinct **Finite State Machine (FSM)** architectures to analyze hardware performance trade-offs:

1. **Moore FSM:** A 5-state machine where output depends solely on the current state. Optimized for stability and synchronous reliability.
2. **Mealy FSM:** A 4-state machine where output depends on the current state and input. Optimized for minimum latency.

## 📊 Performance Analysis (The "Trade-off")
Through simulation using **Icarus Verilog**, I identified a **1-clock cycle latency reduction** in the Mealy implementation. 

| Metric | Moore Model | Mealy Model |
| :--- | :--- | :--- |
| **State Count** | 5 States | 4 States |
| **Detection Speed** | Latency: 1 Cycle | Latency: 0 Cycles (Immediate) |
| **Best Use Case** | Safe/Stable Systems | Ultra-High-Speed Comms |

## 🛠 Tools Used
- **Language:** Verilog HDL
- **Simulation:** Icarus Verilog (vvp)
- **Visualization:** Waveform Render / GTKWave
- **Architecture:** Apple Silicon (M4) Optimized Workflow