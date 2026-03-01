--------------------------------------------------------------------------------
-- Project: 32-Bit RISC Processor Design & Verification
-- Module: Core Top Level (Datapath + Control Unit)
-- Author: Eric Choi
-- Description: Top-level integration of the 32-bit RISC processor.
--              Instantiates and connects the ALU, Register File, and Control Unit.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity core_top is
    port (
        -- Global Signals
        clk          : in  std_logic;
        rst_n        : in  std_logic;

        -- Instruction Memory Interface
        instr_addr   : out std_logic_vector(31 downto 0);
        instr_data   : in  std_logic_vector(31 downto 0);

        -- Data Memory Interface
        data_addr    : out std_logic_vector(31 downto 0);
        data_write   : out std_logic_vector(31 downto 0);
        data_read    : in  std_logic_vector(31 downto 0);
        mem_we       : out std_logic;
        mem_re       : out std_logic
    );
end entity core_top;

architecture structural of core_top is

    -- Internal wires and buses
    -- TBD: Add signals for interconnecting Datapath and Control Unit

begin

    -- TBD: Structural integration of ALU, Control Unit, and RegFile
    -- TODO: Wire up program counter logic and branch resolution
    
    -- Default assigns to prevent floating outputs during synthesis of stub
    instr_addr <= (others => '0');
    data_addr  <= (others => '0');
    data_write <= (others => '0');
    mem_we     <= '0';
    mem_re     <= '0';

end architecture structural;
