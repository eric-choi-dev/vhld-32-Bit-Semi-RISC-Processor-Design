--------------------------------------------------------------------------------
-- Project: 32-Bit RISC Processor Design & Verification
-- Module: ALU Block-Level Assertions
-- Author: Eric Choi
-- Description: Verification properties and sanity checks for the ALU block.
--              Includes zero_flag monitoring and overflow assertions.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu_assert is
    port (
        clk        : in std_logic;
        rst_n      : in std_logic;
        alu_op     : in std_logic_vector(3 downto 0);
        alu_result : in std_logic_vector(31 downto 0);
        zero_flag  : in std_logic;
        overflow   : in std_logic
    );
end entity alu_assert;

architecture verification of alu_assert is

begin
    
    -- VHDL-2008 Concurrent Assertions for ALU sanity checks
    -- Can be synthesized or simulated natively.

    -- TODO: Add PSL or SystemVerilog bind equivalents if required
    
    ----------------------------------------------------------------------------
    -- Property 1: Zero Flag Validity
    ----------------------------------------------------------------------------
    -- CHECK: Zero flag must be HIGH strictly when alu_result is all zeros.
    -- TODO: Implement comprehensive bounds checks logic
    
    process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '1' then
                if (unsigned(alu_result) = 0) then
                    assert (zero_flag = '1') 
                        report "ALU ASSERTION FAILED: zero_flag is '0' but result is zero." 
                        severity error;
                else
                    assert (zero_flag = '0') 
                        report "ALU ASSERTION FAILED: zero_flag is '1' but result is non-zero." 
                        severity error;
                end if;
            end if;
        end if;
    end process;
    
    ----------------------------------------------------------------------------
    -- Property 2: Overflow Detection under Addition
    ----------------------------------------------------------------------------
    -- TODO: Add property for tracking overflow flag behavior based on src_a/src_b sign bits

end architecture verification;
