-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/10/2025 05:01:31 PM
-- Design Name: 
-- Module Name: counter3_tb - counter3_tb_arch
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

entity counter3_tb is
--  Port ( );
end counter3_tb;

architecture counter3_mod_tb_arch of counter3_tb is
    component count3 is
        port( clk, resetn, count_en, dir    : in std_logic;
              sum                           : out std_logic_vector(2 downto 0);
              modulo                        : in std_logic_vector(2 downto 0);
              cout                          : out std_logic);
    end component;
    signal input_clk, input_resetn, input_count_en, input_dir   : std_logic := '0';
    signal out_sum                                              : std_logic_vector(2 downto 0) := "000";
    signal out_cout                                             : std_logic := '0';
    signal input_modulo                                         : std_logic_vector(2 downto 0) := "000";
begin
uut: count3 port map(
    clk => input_clk,
    resetn => input_resetn,
    count_en => input_count_en,
    dir => input_dir,
    sum => out_sum,
    cout => out_cout,
    modulo => input_modulo);

testing: process
begin
input_modulo <= "000";
count_to_10 : for index in 0 to 9 loop
    input_clk <= '1';
    input_resetn <= '1';
    input_count_en <= '1';
    input_dir <= '1';
    
    wait for 10 ns;
    
    input_clk <= '0';
    wait for 10 ns;
end loop;

count_rev : for index in 0 to 9 loop
    input_clk <= '1';
    input_resetn <= '1';
    input_count_en <= '1';
    input_dir <= '0';
    
    wait for 10 ns;
    
    input_clk <= '0';
    wait for 10 ns;
end loop;
wait;
end process;
end counter3_mod_tb_arch;

