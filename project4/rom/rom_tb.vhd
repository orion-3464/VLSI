----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/20/2025 05:46:54 PM
-- Design Name: 
-- Module Name: rom_tb - rom_tb_arch
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity rom_tb is
--  Port ( );
end rom_tb;

architecture rom_tb_arch of rom_tb is
    component rom is
        generic ( coeff_width : integer := 8 );  				            -- width of coefficients (bits)
        
        Port (  clk : in  std_logic;
                en : in  std_logic;				                            -- operation enable
                addr : in  std_logic_vector(2 downto 0);			        -- memory address
                rom_out : out  std_logic_vector(coeff_width-1 downto 0));   -- output data
    end component;
    
    signal clk, en : std_logic := '0';
    signal addr    : std_logic_vector(2 downto 0) := "000";
    signal rom_out : std_logic_vector(7 downto 0) := (others => '0');
    
    constant CLK_PERIOD : time := 20 ns;  -- Clock period (10 ns high, 10 ns low)
begin
    -- Instantiate the ROM
    uut: rom port map ( clk, en, addr, rom_out );

    -- Clock generation process
    clk_process: process
    begin
        clk <= '0';
        wait for CLK_PERIOD / 2;
        clk <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    -- Stimulus process
    testing: process
    begin
        en <= '1';  -- Enable the ROM

        -- Loop through all 3-bit addresses (0 to 7)
        for i in 0 to 7 loop
            addr <= std_logic_vector(to_unsigned(i, 3));  -- Update address
            wait for CLK_PERIOD;  -- Wait for one clock cycle
        end loop;

        -- Stop the simulation
        std.env.stop;
    end process;

end rom_tb_arch;
