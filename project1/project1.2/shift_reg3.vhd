----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/10/2025 11:05:27 AM
-- Design Name: 
-- Module Name: shift_reg3 - rtl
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

entity shift_reg3 is
port (
    clk, rst, si, en, pl, dir   : in std_logic;
    din                         : in std_logic_vector(3 downto 0);
    so                          : out std_logic);
end shift_reg3;

architecture rtl of shift_reg3 is
    signal dff: std_logic_vector(3 downto 0);
begin
edge: process (clk,rst)
begin
    if rst = '0' then
        dff <= (others => '0');
    elsif rising_edge(clk) then
        if pl = '1' then
            dff <= din;
        elsif en = '1' then
            if dir = '0' then -- right shift
                dff <= si & dff(3 downto 1);
            else  -- left shift
                dff <= dff(2 downto 0) & si;
            end if;
        end if;
    end if;
end process;

so <= dff(0) when dir = '0' else
      dff(3) when dir = '1' else
      '0';
end rtl;

