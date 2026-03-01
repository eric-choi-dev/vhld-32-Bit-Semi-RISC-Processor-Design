# 32-Bit RISC Processor Design & RTL Verification

![Language](https://img.shields.io/badge/language-VHDL-blue.svg) ![Tools](https://img.shields.io/badge/tools-ModelSim%20%7C%20Vivado-lightgrey.svg) ![Topic](https://img.shields.io/badge/topic-ASIC%20Design-orange.svg) ![License](https://img.shields.io/badge/license-MIT-green.svg)

## 🚀 Overview

Designed and developed a custom **32-bit RISC Processor Architecture** from the ground up using **VHDL**. This project encompasses the frontend ASIC design flow, focusing heavily on RTL logic design, functional verification with block-level assertions, and rigorous synthesis analysis.

Currently, this public repository highlights the design and strict block-level verification of the **core functional units (ALU and Register File)**. The top-level datapath integration and control unit FSM are currently in the structural modeling phase, emphasizing a modular verification approach before full pipeline execution and system-level synthesis.

## 🛠️ Architecture & RTL Modules

The architecture is partitioned into highly cohesive logical blocks:

* **ALU (Arithmetic Logic Unit)**: Performs 32-bit arithmetic, bitwise, and logical operations with an optimized critical path to satisfy fast timing constraints. Fully implemented and verified.
* **Register File**: Multi-port robust 32-bit memory array (32x32) for simultaneous multi-operand fetching, vital for instruction-level parallelism. Fully implemented and verified.
* **Control Unit**: Instruction decoder and FSM controller. (Currently in stub phase; state machine logic implementation pending).
* **Datapath / Core Top**: Top-level wrapper instantiating all subsystems. (Currently in the structural modeling phase, establishing memory interfaces and default routing prior to full integration).

## 🔍 Verification Strategy

A comprehensive block-level verification environment ensures functional correctness across edge cases:

* **Dynamic Simulation Testbenches**: Developed stimuli generators (`tb_riscv_alu.vhd`) for modeling varied operational behaviors, dynamic inputs, and corner cases utilizing ModelSim.
* **Block-Level Assertions**: Implemented robust sanity checks throughout the RTL to catch timing and logical violations natively at compilation, dramatically accelerating debugging bandwidth.
* **Corner-case Coverage**: Validated zero-flag logic, overflow bounds in signed arithmetic, and complex shift operations to guarantee silicon-level reliability.

## 📊 Synthesis & PPA Optimization

Synthesized the core functional units utilizing **Xilinx Vivado**, targeting an aggressive standard-cell timing library. Extensive design iterations resolved layout limitations:

* **Performance**: Optimized critical timing paths (setup/hold) inside the ALU branching mechanisms to maximize achievable clock frequency.
* **Area & Power**: Leveraged efficient logic modeling to significantly reduce slice/LUT utilization, adhering strictly to practical ASIC limitations.

## 📂 Directory Structure

Our project adopts an industry-standard directory hierarchy tailored for real-world ASIC / FPGA workflows:

```text
risc-semi/
├── docs/                 # Architecture diagrams, specifications, and PPA reports
├── scripts/              # Automated build, sim, and synthesis scripts
│   ├── sim_modelsim.tcl  # Tcl parameters for running ModelSim batches
│   └── synth_vivado.tcl  # Toolchain constraints and Vivado synthesis run scripts
├── src/                  # Synthesizable RTL code (VHDL)
│   ├── rtl/
│   │   ├── alu.vhd             # 32-bit ALU Implementation (Completed)
│   │   ├── register_file.vhd   # 32x32 Register Array (Completed)
│   │   ├── control_unit.vhd    # Instruction Decoder (Stub)
│   │   └── core_top.vhd        # Top-Level Integration (Stub)
├── tb/                   # Verification environment and Testbenches
│   ├── assertions/       # Block-level sanity and functional assertions
│   └── vhd/
│       └── tb_riscv_alu.vhd    # Comprehensive ALU testbench
└── README.md             # Project overview (You are here)
```
## ⚙️ How to Run

### 1️⃣ Simulation (ModelSim)
To execute the dynamic testbench and review wave diagrams interactively:
```bash
# Navigate to simulation directory
cd tb/

# Execute the predefined Tcl simulation script
vsim -do ../scripts/sim_modelsim.tcl
```

### 2️⃣ RTL Synthesis (Xilinx Vivado)
Compile the project, elaborate the design, and generate PPA estimates:
```bash
# Form Vivado instance & Execute Synthesis flow in Batch Mode
vivado -mode batch -source scripts/synth_vivado.tcl
```
