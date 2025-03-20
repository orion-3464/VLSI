library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity fir_tb is
--  Port ( );
end fir_tb;

architecture fir_tb_arch of fir_tb is
    component fir is
        port (
            clk, rst, valid_in : in std_logic;
            x                  : in std_logic_vector(7 downto 0);
            valid_out          : out std_logic;
            y                  : out std_logic_vector(19 downto 0));
    end component;
    
    signal clk, rst, valid_in, valid_out : std_logic := '0';
    signal y                             : std_logic_vector(19 downto 0) := (others => '0');
    signal x                             : std_logic_vector(7 downto 0) := (others => '0');
    
begin
uut: fir port map (clk, rst, valid_in, x, valid_out, y);

testing: process
begin
    clk <= '1';
    x <= X"01";
    valid_in <= '1';
    rst <= '0';
    
    wait for 10 ns;
    clk <= '0';
    
    wait for 10ns;
    clk <= '1';
    
    wait for 10 ns;
    clk <= '0';
    
    wait for 10ns;
    clk <= '1';
    
    wait for 10 ns;
    clk <= '0';
    
    wait for 10ns;
    clk <= '1';
    
    wait for 10 ns;
    clk <= '0';
    
    wait for 10ns;
    clk <= '1';
    
    wait for 10 ns;
    clk <= '0';
    
    wait for 10ns;
    clk <= '1';
    
    wait for 10 ns;
    clk <= '0';
    
    wait for 10ns;
    clk <= '1';
    
    wait for 10 ns;
    clk <= '0';
    
    wait;
end process;
end fir_tb_arch;

