library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_adder_tb is
--  Port ( );
end half_adder_tb;

architecture half_adder_tb_arch of half_adder_tb is
component half_adder is
    port(
        A, B    : in std_logic;
        S, C    : out std_logic);
end component;
    signal A, B, S, C : std_logic;
begin
uut: half_adder port map ( A, B, S, C );

testing: process
begin
    A <= '0';
    B <= '0';
    
    wait for 10 ns;
    
    A <= '0';
    B <= '1';
    
    wait for 10 ns;
    
    A <= '1';
    B <= '0';
    
    wait for 10 ns;
    
    A <= '1';
    B <= '1';
    
    wait for 10 ns;
    
    --wait
    std.env.stop;
end process;
end half_adder_tb_arch;
