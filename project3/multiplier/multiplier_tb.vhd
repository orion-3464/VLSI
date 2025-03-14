library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity multiplier_tb is
--  Port ( );
end multiplier_tb;

architecture multiplier_tb_arch of multiplier_tb is
component multiplier is
    port(
        A, B    : in std_logic_vector(3 downto 0);
        clk     : in std_logic;
        Mout    : out std_logic_vector(7 downto 0));
end component;
    signal A, B     : std_logic_vector(3 downto 0) := "0000";
    signal clk      : std_logic := '0';
    signal Mout     : std_logic_vector(7 downto 0) := X"00";
begin
uut:    multiplier port map ( A, B, clk, Mout );

testing: process
begin
    clk <= '1';
    A <= "0000";
    B <= "0000";
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    clk <= '1';
    A <= "0001";
    B <= "0001";
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    clk <= '1';
    A <= "0100";
    B <= "0010";
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    clk <= '1';
    A <= "0010";
    B <= "0100";
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    clk <= '1';
    A <= "0101";
    B <= "0111";
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    clk <= '1';
    A <= "1110";
    B <= "0011";
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    clk <= '1';
    A <= "1100";
    B <= "1001";
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    clk <= '1';
    A <= "1111";
    B <= "1111";
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    std.env.stop;
end process;
end multiplier_tb_arch;

