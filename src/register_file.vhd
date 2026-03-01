--------------------------------------------------------------------------------
-- Project: 32-Bit RISC Processor Design & Verification
-- Module: Register File (32x32)
-- Author: Eric Choi
-- Description: Standard 32-bit, 32-entry Register File for RISC architecture.
--              Features asynchronous read (2 ports) and synchronous write (1 port).
--              Register 0 (x0) is hardwired to zero.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity register_file is
    generic (
        DATA_WIDTH : integer := 32;
        ADDR_WIDTH : integer := 5
    );
    port (
        clk        : in  std_logic;
        rst_n      : in  std_logic;
        
        -- Read Port 1
        read_reg1  : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
        read_data1 : out std_logic_vector(DATA_WIDTH-1 downto 0);
        
        -- Read Port 2
        read_reg2  : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
        read_data2 : out std_logic_vector(DATA_WIDTH-1 downto 0);
        
        -- Write Port
        write_ena  : in  std_logic;
        write_reg  : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
        write_data : in  std_logic_vector(DATA_WIDTH-1 downto 0)
    );
end entity register_file;

architecture rtl of register_file is
    type reg_array_type is array (0 to (2**ADDR_WIDTH)-1) of std_logic_vector(DATA_WIDTH-1 downto 0);
    signal registers : reg_array_type;

begin
    -- Asynchronous Read (Combinational)
    -- Hardwire x0 to 0
    read_data1 <= (others => '0') when (unsigned(read_reg1) = 0) else registers(to_integer(unsigned(read_reg1)));
    read_data2 <= (others => '0') when (unsigned(read_reg2) = 0) else registers(to_integer(unsigned(read_reg2)));

    -- Synchronous Write
    process(clk, rst_n)
    begin
        if rst_n = '0' then
            -- Reset all internal registers for clean simulation start
            for i in 0 to (2**ADDR_WIDTH)-1 loop
                registers(i) <= (others => '0');
            end loop;
        elsif rising_edge(clk) then
            if write_ena = '1' and unsigned(write_reg) /= 0 then
                registers(to_integer(unsigned(write_reg))) <= write_data;
            end if;
        end if;
    end process;

end architecture rtl;
