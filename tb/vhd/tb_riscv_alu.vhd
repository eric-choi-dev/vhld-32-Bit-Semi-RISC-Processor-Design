--------------------------------------------------------------------------------
-- Project: 32-Bit RISC Processor Design & Verification
-- Module: Testbench for riscv_alu
-- Author: Eric Choi
-- Description: Block-level verification of the riscv_alu module.
--              Includes self-checking assertions and corner case simulations.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_riscv_alu is
end entity tb_riscv_alu;

architecture bench of tb_riscv_alu is
    -- Clock and Reset (Although not explicitly required for combinatorial ALU)
    constant CLK_PERIOD : time := 10 ns;
    
    -- DUT signals
    signal s_src_a     : std_logic_vector(31 downto 0);
    signal s_src_b     : std_logic_vector(31 downto 0);
    signal s_alu_op    : std_logic_vector(3 downto 0);
    signal s_alu_result : std_logic_vector(31 downto 0);
    signal s_zero      : std_logic;
    signal s_carry     : std_logic;
    signal s_overflow  : std_logic;

begin
    -- Instantiate the Unit Under Test (UUT)
    uut: entity work.riscv_alu
        generic map (DATA_WIDTH => 32)
        port map (
            src_a      => s_src_a,
            src_b      => s_src_b,
            alu_op     => s_alu_op,
            alu_result => s_alu_result,
            zero_flag  => s_zero,
            carry_out  => s_carry,
            overflow   => s_overflow
        );

    -- Test Stimulus Process
    stim_proc: process
    begin
        -- Initialize inputs
        s_src_a <= (others => '0');
        s_src_b <= (others => '0');
        s_alu_op <= "0000"; -- ADD
        wait for 10 ns;

        -- Test Case 1: Simple Addition
        report "Test Case 1: 5 + 3";
        s_src_a <= std_logic_vector(to_unsigned(5, 32));
        s_src_b <= std_logic_vector(to_unsigned(3, 32));
        s_alu_op <= "0000"; -- ADD
        wait for CLK_PERIOD;
        assert (s_alu_result = std_logic_vector(to_unsigned(8, 32))) report "ADD failed: result is not 8" severity error;
        assert (s_zero = '0') report "ADD failed: zero flag error" severity error;

        -- Test Case 2: Zero Flag Detection
        report "Test Case 2: 10 - 10";
        s_src_a <= std_logic_vector(to_unsigned(10, 32));
        s_src_b <= std_logic_vector(to_unsigned(10, 32));
        s_alu_op <= "0001"; -- SUB
        wait for CLK_PERIOD;
        assert (s_alu_result = (others => '0')) report "SUB failed: result is not 0" severity error;
        assert (s_zero = '1') report "SUB failed: zero flag not set" severity error;

        -- Test Case 3: Overflow Detection (Signed Addition)
        report "Test Case 3: Positive Overflow";
        s_src_a <= X"7FFFFFFF"; -- Max positive signed integer
        s_src_b <= X"00000001";
        s_alu_op <= "0000"; -- ADD
        wait for CLK_PERIOD;
        assert (s_overflow = '1') report "OVERFLOW failed: not set on positive overflow" severity error;

        -- Test Case 4: SLL (Shift Left Logical)
        report "Test Case 4: 1 << 3";
        s_src_a <= std_logic_vector(to_unsigned(1, 32));
        s_src_b <= std_logic_vector(to_unsigned(3, 32));
        s_alu_op <= "0101"; -- SLL
        wait for CLK_PERIOD;
        assert (s_alu_result = std_logic_vector(to_unsigned(8, 32))) report "SLL failed: result is not 8" severity error;

        -- Finish Simulation
        report "Simulation Completed Successfully" severity note;
        wait;
    end process stim_proc;

end architecture bench;