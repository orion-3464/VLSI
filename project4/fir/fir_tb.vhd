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
        y                  : out std_logic_vector(18 downto 0));
    end component;
    
    signal clk, rst, valid_in, valid_out    : std_logic := '0';
    signal x                                : std_logic_vector(7 downto 0) := (others => '0');   
    signal y                                : std_logic_vector(18 downto 0) := (others => '0');
    
    constant clk_period: time := 20ns;
begin
uut: fir port map ( clk, rst, valid_in, x, valid_out, y );

clock: process
begin
    clk <= '1';
    wait for clk_period / 2;
    
    clk <= '0';
    wait for clk_period / 2;
end process;

testing: process
begin
-- first round    
    rst <= '1';
    valid_in <= '1';
    x <= X"D0";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
-- second round    
    rst <= '1';
    valid_in <= '1';
    x <= X"E7";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
-- three round    
    rst <= '1';
    valid_in <= '1';
    x <= X"20";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
    
    
    rst <= '1';
    valid_in <= '1';
    x <= X"E9";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;

    rst <= '1';
    valid_in <= '1';
    x <= X"A1";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;

    rst <= '1';
    valid_in <= '1';
    x <= X"18";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;

    rst <= '1';
    valid_in <= '1';
    x <= X"47";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;

    rst <= '1';
    valid_in <= '1';
    x <= X"8C";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
    
    
-- reset    
    valid_in <= '1';
    x <= X"02";
    
    wait for clk_period;
    rst <= '0';
    valid_in <= '0';
    wait for clk_period;
    
    for i in 0 to 5 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
-- fourth round    
    rst <= '1';
    valid_in <= '1';
    x <= X"02";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
    
    rst <= '1';
    valid_in <= '1';
    x <= X"02";
    wait for clk_period;
    
    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
    
    std.env.stop;
    
end process;
end fir_tb_arch;
