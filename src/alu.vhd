--------------------------------------------------------------------------------
-- Project: 32-Bit RISC Processor Design & Verification
-- Module: Arithmetic Logic Unit (ALU)
-- Author: Eric Choi
-- Description: Standard 32-bit ALU implementing basic arithmetic, logical, 
--              and comparison operations based on RISC architecture principles.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity riscv_alu is
    generic (
        DATA_WIDTH : integer := 32
    );
    port (
        -- Inputs
        src_a     : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        src_b     : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        alu_op    : in  std_logic_vector(3 downto 0); -- ALU Operation Control

        -- Outputs
        alu_result : out std_logic_vector(DATA_WIDTH-1 downto 0);
        zero_flag  : out std_logic;
        carry_out  : out std_logic;
        overflow   : out std_logic
    );
end entity riscv_alu;

architecture rtl of riscv_alu is
    signal res_add : std_logic_vector(DATA_WIDTH downto 0); -- Extended for carry
    signal res_sub : std_logic_vector(DATA_WIDTH downto 0);
    signal temp_res : std_logic_vector(DATA_WIDTH-1 downto 0);

begin
    -- ALU Operation Mapping (Typical RISC OpCodes)
    -- 0000: ADD
    -- 0001: SUB
    -- 0010: AND
    -- 0011: OR
    -- 0100: XOR
    -- 0101: SLL (Shift Left Logical)
    -- 0110: SRL (Shift Right Logical)
    -- 0111: SLT (Set Less Than - Signed)

    -- Arithmetic Units
    res_add <= std_logic_vector(unsigned('0' & src_a) + unsigned('0' & src_b));
    res_sub <= std_logic_vector(unsigned('0' & src_a) - unsigned('0' & src_b));

    process (src_a, src_b, alu_op, res_add, res_sub)
    begin
        -- Default outputs
        carry_out <= '0';
        overflow <= '0';
        
        case alu_op is
            when "0000" => -- ADD
                temp_res <= res_add(DATA_WIDTH-1 downto 0);
                carry_out <= res_add(DATA_WIDTH);
                
                -- Overflow detection for signed addition
                if (src_a(DATA_WIDTH-1) = src_b(DATA_WIDTH-1)) and (src_a(DATA_WIDTH-1) /= res_add(DATA_WIDTH-1)) then
                    overflow <= '1';
                end if;

            when "0001" => -- SUB
                temp_res <= res_sub(DATA_WIDTH-1 downto 0);
                carry_out <= res_sub(DATA_WIDTH);
                
                -- Overflow detection for signed subtraction
                if (src_a(DATA_WIDTH-1) /= src_b(DATA_WIDTH-1)) and (temp_res(DATA_WIDTH-1) /= src_a(DATA_WIDTH-1)) then
                    overflow <= '1';
                end if;

            when "0010" => -- AND
                temp_res <= src_a and src_b;
            when "0011" => -- OR
                temp_res <= src_a or src_b;
            when "0100" => -- XOR
                temp_res <= src_a xor src_b;
            
            when "0101" => -- SLL
                temp_res <= std_logic_vector(shift_left(unsigned(src_a), to_integer(unsigned(src_b(4 downto 0)))));
            when "0110" => -- SRL
                temp_res <= std_logic_vector(shift_right(unsigned(src_a), to_integer(unsigned(src_b(4 downto 0)))));

            when "0111" => -- SLT (Signed Comparison)
                if (signed(src_a) < signed(src_b)) then
                    temp_res <= std_logic_vector(to_unsigned(1, DATA_WIDTH));
                else
                    temp_res <= (others => '0');
                end if;

            when others =>
                temp_res <= (others => '0');
        end case;
    end process;

    -- Zero Flag detection
    zero_flag <= '1' when (temp_res = (others => '0')) else '0';
    alu_result <= temp_res;

end architecture rtl;