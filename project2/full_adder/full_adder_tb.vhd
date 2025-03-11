library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder_tb is
--  Port ( );
end full_adder_tb;

architecture full_adder_tb_arch of full_adder_tb is
component full_adder is
    port(
        A_in, B_in, Cin     : in std_logic;
        S_out, Cout         : out std_logic);
end component;
    signal A_in, B_in, Cin, S_out, Cout : std_logic;
begin
uut: full_adder port map (A_in, B_in, Cin, S_out, Cout); 

testing: process
begin
    A_in <= '0';
    B_in <= '0';
    Cin <= '0';
    
    wait for 10 ns;
    
    A_in <= '0';
    B_in <= '0';
    Cin <= '1';
    
    wait for 10 ns;
    
    A_in <= '0';
    B_in <= '1';
    Cin <= '0';
    
    wait for 10 ns;
    
    A_in <= '0';
    B_in <= '1';
    Cin <= '1';
    
    wait for 10 ns;
    
    A_in <= '1';
    B_in <= '0';
    Cin <= '0';
    
    wait for 10 ns;
    
    A_in <= '1';
    B_in <= '0';
    Cin <= '1';
    
    wait for 10 ns;
    
    A_in <= '1';
    B_in <= '1';
    Cin <= '0';
    
    wait for 10 ns;
    
    A_in <= '1';
    B_in <= '1';
    Cin <= '1';
    
    wait for 10 ns;
    std.env.stop;
end process;
end full_adder_tb_arch;

