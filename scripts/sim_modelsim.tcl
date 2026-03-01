# ------------------------------------------------------------------------------
# Project: 32-Bit RISC Processor Design & Verification
# Script: ModelSim Simulation Automation
# Author: Eric Choi
# Description: Tcl script to compile VHDL sources, tb, and run simulation.
#              Automatically logs signals and shows wave window.
# ------------------------------------------------------------------------------

# Create and map work library
if {[file exists work]} {
    vdel -lib work -all
}
vlib work
vmap work work

# Compile Design Files (RTL)
puts ">>> Compiling RTL Modules..."
catch { vcom -2008 -work work ../src/rtl/riscv_alu.vhd }
vcom -2008 -work work ../src/alu.vhd
vcom -2008 -work work ../src/register_file.vhd
vcom -2008 -work work ../src/control_unit.vhd
vcom -2008 -work work ../src/core_top.vhd

# Compile Assertions & Testbenches
puts ">>> Compiling Testbenches and Assertions..."
vcom -2008 -work work ../tb/assertions/alu_assert.vhd
catch { vcom -2008 -work work ../tb/vhd/tb_riscv_alu.vhd }
vcom -2008 -work work ../tb/vhd/tb_core_top.vhd

# Load the core testbench simulation
puts ">>> Loading Simulation: tb_core_top..."
vsim -voptargs="+acc" work.tb_core_top

# Add waves
add wave -divider "Top Level Signals"
add wave -position insertpoint sim:/tb_core_top/*

# Run Simulation
run 2 us
wave zoom full

puts ">>> Simulation finished. Check the wave window for core pipeline behavior."
