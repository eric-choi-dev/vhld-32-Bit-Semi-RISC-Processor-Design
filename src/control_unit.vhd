--------------------------------------------------------------------------------
-- Project: 32-Bit RISC Processor Design & Verification
-- Module: Control Unit
-- Author: Eric Choi
-- Description: Decodes instructions and generates control signals for the 
--              Datapath components (ALU, RegFile, Memory, etc).
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity control_unit is
    port (
        -- Inputs
        clk          : in  std_logic;
        rst_n        : in  std_logic;
        instruction  : in  std_logic_vector(31 downto 0);
        zero_flag    : in  std_logic;

        -- Outputs
        reg_write_en : out std_logic;
        alu_op       : out std_logic_vector(3 downto 0);
        alu_src      : out std_logic;
        mem_read     : out std_logic;
        mem_write    : out std_logic;
        mem_to_reg   : out std_logic;
        branch       : out std_logic
    );
end entity control_unit;

architecture rtl of control_unit is

begin

    -- TODO: Implement FSM for instruction decoding
    -- TODO: Add pipelined hazard detection and forwarding logic control
    
    -- Default signal assignments to prevent floating outputs
    reg_write_en <= '0';
    alu_op       <= (others => '0');
    alu_src      <= '0';
    mem_read     <= '0';
    mem_write    <= '0';
    mem_to_reg   <= '0';
    branch       <= '0';

end architecture rtl;
