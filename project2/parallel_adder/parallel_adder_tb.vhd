library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity parallel_adder4_tb is
--  Port ( );
end parallel_adder4_tb;

architecture parallel_adder4_tb_arch of parallel_adder4_tb is
component parallel_adder4 is
    port(
        A, B        : in std_logic_vector(3 downto 0);
        Cin         : in std_logic;
        Sout        : out std_logic_vector(3 downto 0);
        Cout        : out std_logic);
end component;
    signal Cin, Cout  : std_logic;
    signal A, B, Sout : std_logic_vector(3 downto 0);
begin
uut: parallel_adder4 port map ( A, B, Cin, Sout, Cout );

testing: process
begin
    A <= "0000";
    B <= "0000";
    Cin <= '0';
    
    wait for 10ns;
    
    A <= "0001";
    B <= "0001";
    Cin <= '0';
    
    wait for 10ns;
    
    A <= "0010";
    B <= "0010";
    Cin <= '0';
    
    wait for 10ns;
    
    A <= "0011";
    B <= "0011";
    Cin <= '0';
    
    wait for 10ns;
    
    A <= "0100";
    B <= "0100";
    Cin <= '0';
    
    wait for 10ns;
    
    A <= "1111";
    B <= "1111";
    Cin <= '0';
    
    wait for 10ns;
    
    A <= "1111";
    B <= "1111";
    Cin <= '1';
    
    wait for 10ns;
end process;
end parallel_adder4_tb_arch;
