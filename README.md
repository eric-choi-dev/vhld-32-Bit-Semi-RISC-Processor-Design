# 🚀 32-Bit RISC Processor Design & RTL Verification

![VHDL](https://img.shields.io/badge/VHDL-005C84?style=for-the-badge&logo=vhdl&logoColor=white)
![ModelSim](https://img.shields.io/badge/ModelSim-005571?style=for-the-badge)
![Xilinx Vivado](https://img.shields.io/badge/Vivado-E31837?style=for-the-badge&logo=amd&logoColor=white)
![ASIC Design](https://img.shields.io/badge/ASIC_Design-4B0082?style=for-the-badge&logo=microchip&logoColor=white)

## 💡 Overview

Designed and developed a custom **32-bit RISC Processor Architecture** from the ground up using **VHDL**. This project encompasses the complete frontend ASIC design flow, including RTL logic design, functional verification with block-level assertions, and rigorous synthesis analysis to meet stringent **Power, Performance, and Area (PPA) targets**.

The processor is modeled accurately at the Register Transfer Level (RTL), capable of executing a customized instruction set architecture (ISA) smoothly while resolving critical architectural bottlenecks such as pipeline hazards and data forwarding.

## 🛠️ Architecture & RTL Modules

The architecture is partitioned into highly cohesive logical blocks:

* **ALU (Arithmetic Logic Unit)**: Performs 32-bit arithmetic and bitwise conceptually complex operations with an optimized critical path to satisfy fast timing constraints.
* **Control Unit**: Decodes instructions and orchestrates datapath execution paths, meticulously engineered to minimize latency and area overhead.
* **Register File**: Multi-port robust 32-bit memory array for simultaneous multi-operand fetching, vital for instruction-level parallelism.
* **Datapath / Core Top**: Integration of all subsystems with pipelined stages to guarantee high throughput and dynamic data consistency.

## 🔍 Verification Strategy

A comprehensive verification environment ensures functional correctness across edge cases:

* **Dynamic Simulation Testbenches**: Developed stimuli generators (`tb_core_top.vhd`) for modeling varied instruction streams, data dependencies, and interrupt behaviors utilizing ModelSim.
* **Block-Level Assertions**: Implemented robust sanity checks (`alu_assert.vhd`) throughout RTL to catch timing and logical violations natively at compilation, dramatically accelerating debugging verification bandwidth.
* **Corner-case Coverage**: Validated pipeline stall/flush events, data-forwarding logic validity, and extreme arithmetic bounds resolution.

## 📊 Synthesis & PPA Optimization

Synthesized the entire core utilizing **Xilinx Vivado**, targeting an aggressive standard-cell timing library. Extensive design iterations resolved layout limitations:

* **Performance**: Optimized critical timing paths (setup/hold) inside the ALU and branching mechanisms to maximize achievable clock frequency.
* **Area**: Refactored logic within the Control Unit to significantly reduce slice/LUT utilization, avoiding redundant state decoding logic.
* **Power**: Leveraged operand-isolation techniques resulting in low-power operations, thereby adhering strictly to practical ASIC limitations.

## 📂 Directory Structure

Our project adopts an industry-standard directory hierarchy tailored for real-world ASIC / FPGA workflows:

```text
risc-semi/
├── docs/                 # Architecture diagrams, specifications, and PPA reports
│   ├── Architecture_Diagram.pdf
│   └── PPA_Report.pdf
├── scripts/              # Automated build, sim, and synthesis scripts
│   ├── sim_modelsim.tcl  # Tcl parameters for running ModelSim batches
│   └── synth_vivado.tcl  # Toolchain constraints and Vivado synthesis run scripts
├── src/                  # Synthesizable RTL code (VHDL)
│   ├── alu.vhd           # 32-bit ALU Implementation
│   ├── control_unit.vhd  # Instruction Decoder & Controller
│   ├── register_file.vhd # 32x32 Register Array
│   └── core_top.vhd      # Top-Level Integration (Datapath)
├── tb/                   # Verification environment and Testbenches
│   ├── assertions/       # Block-level sanity and functional assertions
│   │   └── alu_assert.vhd
│   └── tb_core_top.vhd   # Comprehensive top-level processor testbench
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
