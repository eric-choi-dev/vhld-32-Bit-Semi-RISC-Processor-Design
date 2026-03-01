--------------------------------------------------------------------------------
-- Project: 32-Bit RISC Processor Design & Verification
-- Module: Top-Level Processor Testbench
-- Author: Eric Choi
-- Description: Dynamic testbench for core_top. Validates instruction sequence
--              execution and memory mapping.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_core_top is
end entity tb_core_top;

architecture bench of tb_core_top is

    -- Clock and Reset parameters
    constant CLK_PERIOD : time := 10 ns;
    signal clk          : std_logic := '0';
    signal rst_n        : std_logic := '0';

    -- UUT Signals
    signal instr_addr   : std_logic_vector(31 downto 0);
    signal instr_data   : std_logic_vector(31 downto 0) := (others => '0');
    signal data_addr    : std_logic_vector(31 downto 0);
    signal data_write   : std_logic_vector(31 downto 0);
    signal data_read    : std_logic_vector(31 downto 0) := (others => '0');
    signal mem_we       : std_logic;
    signal mem_re       : std_logic;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut_core: entity work.core_top
        port map (
            clk        => clk,
            rst_n      => rst_n,
            instr_addr => instr_addr,
            instr_data => instr_data,
            data_addr  => data_addr,
            data_write => data_write,
            data_read  => data_read,
            mem_we     => mem_we,
            mem_re     => mem_re
        );

    -- Clock Generation
    clk <= not clk after CLK_PERIOD / 2;

    -- Stimulus Process
    stim_proc: process
    begin
        -- Assert Reset
        rst_n <= '0';
        wait for 20 ns;
        rst_n <= '1';
        wait for 10 ns;

        -- TODO: Add instruction memory initialization and full pipeline simulation
        -- TODO: Provide synthetic instruction streams via instr_data for branch testing
        
        -- Let simulation run for a while to observe initial pipeline stages
        wait for 1000 ns;
        
        report "Simulation Complete (Skeleton Execution)" severity note;
        wait;
    end process stim_proc;

end architecture bench;
