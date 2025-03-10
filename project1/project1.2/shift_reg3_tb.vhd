----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/10/2025 11:30:41 AM
-- Design Name: 
-- Module Name: shift_reg3_tb - shift_reg3_tb_arch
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity shift_reg3_tb is
--  Port ( );
end shift_reg3_tb;

architecture shift_reg3_tb_arch of shift_reg3_tb is
    component shift_reg3 is
    port (
        clk, rst, si, en, pl, dir   : in std_logic;
        din                         : in std_logic_vector(3 downto 0);
        so                          : out std_logic);
    end component;
    
    -- Signals Declarations
    signal input_clk, input_rst, input_si, input_en, input_pl, input_dir : std_logic := '0';
    signal input_din : std_logic_vector(3 downto 0) := "0000";
    signal output_so : std_logic := '0';
begin

uut: shift_reg3 port map ( input_clk, input_rst, input_si, input_en, input_pl, input_dir, input_din, output_so);

testing: process
begin
    input_din <= "0110";
    -- case 1 
    input_clk <= '1';
    input_rst <= '1';
    input_si <= '0';
    input_en <= '1';
    input_pl <= '1';
    input_dir <= '1';
    
    
    wait for 10ns;
    
    input_clk <= '0';
    
    wait for 10ns;
    
    -- case 2 -> left shifts
    left_shifts: for index in 0 to 1 loop
    input_clk <= '1';
    input_rst <= '1';
    input_si <= '0';
    input_en <= '1';
    input_pl <= '0';
    input_dir <= '1';
        
    wait for 10ns;
    
    input_clk <= '0';
    
    wait for 10ns;
    
    end loop left_shifts;
        
    -- case 3 -> left shift
    input_clk <= '1';
    input_rst <= '1';
    input_si <= '1';
    input_en <= '1';
    input_pl <= '0';
    input_dir <= '1';
        
    wait for 10ns;
    
    input_clk <= '0';
    
    wait for 10ns;
    
    -- case 4 -> right shift
    input_clk <= '1';
    input_rst <= '1';
    input_si <= '1';
    input_en <= '1';
    input_pl <= '0';
    input_dir <= '0';
        
    wait for 10ns;
    
    input_clk <= '0';
    
    wait for 10ns;

    -- case 5 -> reset
    input_din <= "1111";
    input_clk <= '1';
    input_rst <= '1';
    input_si <= '1';
    input_en <= '1';
    input_pl <= '1';
    input_dir <= '0';
        
    wait for 10ns;
    
    input_clk <= '0';
    input_rst <= '0';
    wait for 10ns;

    
    -- end
    --wait;
    --wait for 10ns;
    std.env.stop;
end process; 

end shift_reg3_tb_arch;

