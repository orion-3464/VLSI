library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity fir_half_tb is
--  Port ( );
end fir_half_tb;

architecture fir_half_tb_arch of fir_half_tb is
    component fir_half is
        port (
        clk, rst, valid_in : in std_logic;
        x                  : in std_logic_vector(7 downto 0);
        rom_out, ram_out   : out std_logic_vector(7 downto 0);
        valid_out          : out std_logic);
    end component;
    
    signal clk, rst, valid_in, valid_out    : std_logic := '0';
    signal rom_out, ram_out, x              : std_logic_vector(7 downto 0) := (others => '0');   
    
    constant clk_period: time := 20ns;
begin
uut: fir_half port map ( clk, rst, valid_in, x, rom_out, ram_out, valid_out );

clock: process
begin
    clk <= '1';
    wait for clk_period / 2;
    
    clk <= '0';
    wait for clk_period / 2;
end process;

testing: process
begin    
    rst <= '1';
    valid_in <= '1';
    x <= X"01";
    wait for clk_period;
    
    for i in 0 to 20 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
    
    rst <= '1';
    valid_in <= '1';
    x <= X"02";
    wait for clk_period;
    
    for i in 0 to 10 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
    std.env.stop;
end process;
end fir_half_tb_arch;

