----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/21/2025 02:38:18 PM
-- Design Name: 
-- Module Name: fir_half - fir_half_arch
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

entity fir_half is
    clk, rst, valid_in : in std_logic;
    x                  : in std_logic_vector(7 downto 0);
end fir_half;

architecture fir_half_arch of fir_half is
    component ctrl_unit is
        port (
            clk, rst, valid_in          : in std_logic;
            rom_address, ram_address    : out std_logic_vector(2 downto 0);
            mac_init, we, en            : out std_logic);
    end component;
    
    component ram is
        generic ( data_width : integer := 8 );                         
        
        port (  clk  : in std_logic;
                we   : in std_logic;                                    
                en   : in std_logic;				                    
                addr : in std_logic_vector(2 downto 0);                 
                di   : in std_logic_vector(data_width-1 downto 0);		
                do   : out std_logic_vector(data_width-1 downto 0));    
    end component;
    
    component rom is
        generic ( coeff_width : integer :=8 );  				            
        
        Port (  clk : in  std_logic;
                en : in  std_logic;				                            
                addr : in  std_logic_vector(2 downto 0);			        
                rom_out : out  std_logic_vector(coeff_width-1 downto 0));   
    end component;
begin


end fir_half_arch;
