# ------------------------------------------------------------------------------
# Project: 32-Bit RISC Processor Design & Verification
# Script: Vivado Synthesis Batch Automation
# Author: Eric Choi
# Description: Standard Tcl script for reading RTL, synthesizing the top module,
#              and generating PPA (Power, Performance, Area) reports.
# ------------------------------------------------------------------------------

# 1. Define target Part and Top Module
set PART xc7a100tcsg324-1
set TOP_MODULE core_top

# 2. Read VHDL Sources
puts ">>> Reading VHDL RTL sources..."
read_vhdl -library work [glob ../src/*.vhd]
catch { read_vhdl -library work [glob ../src/rtl/*.vhd] }

# 3. Read Constraints (if any)
# read_xdc ../constraints/timing.xdc

# 4. Synthesize Design
puts ">>> Synthesizing Design ($TOP_MODULE) for part ($PART)..."
synth_design -top $TOP_MODULE -part $PART -retiming

# 5. Generate Reports (PPA)
puts ">>> Generating Utilization and Timing Reports..."
report_utilization -file ../docs/PPA_Report_Utilization.txt
report_timing_summary -file ../docs/PPA_Report_Timing.txt
report_power -file ../docs/PPA_Report_Power.txt

# 6. Write Checkpoint for later implementation
# write_checkpoint -force ../docs/synth_checkpoint.dcp

puts ">>> Synthesis completed and reports generated successfully!"
