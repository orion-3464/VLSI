library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder_tb is
--  Port ( );
end full_adder_tb;

architecture full_adder_tb_arch of full_adder_tb is
component full_adder is
    port(
        A, B, Cin   : in std_logic;
        clk         : in std_logic;
        S, Cout     : out std_logic);
end component;
    signal A, B, Cin, clk: std_logic := '0';
    signal S, Cout : std_logic;
begin
uut: full_adder port map (A, B, Cin, clk, S, Cout);

testing: process
begin
    clk <= '0';
    wait for 10 ns;

    clk <= '1';
    A <= '0';
    B <= '0';
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    
    wait for 10 ns;
    
    clk <= '1';
    A <= '0';
    B <= '0';
    Cin <= '1';
    
    wait for 10 ns;
    
    clk <= '0';
    
    wait for 10 ns;
    
    clk <= '1';
    A <= '0';
    B <= '1';
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    
    wait for 10 ns;
    
    clk <= '1';
    A <= '0';
    B <= '1';
    Cin <= '1';
    
    wait for 10 ns;
    
    clk <= '0';
    
    wait for 10 ns;
    
    clk <= '1';
    A <= '1';
    B <= '0';
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    
    wait for 10 ns;
    
    clk <= '1';
    A <= '1';
    B <= '0';
    Cin <= '1';
    
    wait for 10 ns;
    
    clk <= '0';
    
    wait for 10 ns;
    
    clk <= '1';
    A <= '1';
    B <= '1';
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    
    wait for 10 ns;
    
    clk <= '1';
    A <= '1';
    B <= '1';
    Cin <= '1';
    
    wait for 10 ns;
    
    clk <= '0';
    
    wait for 10 ns;
    
    std.env.stop;
end process;
end full_adder_tb_arch;

