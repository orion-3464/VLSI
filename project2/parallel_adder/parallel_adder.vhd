library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity parallel_adder4 is
    port(
        A, B        : in std_logic_vector(3 downto 0);
        Cin         : in std_logic;
        Sout        : out std_logic_vector(3 downto 0);
        Cout        : out std_logic);
end parallel_adder4;

architecture parallel_adder4_struct of parallel_adder4 is
component full_adder is
    port(
        A_in, B_in, Cin     : in std_logic;
        S_out, Cout         : out std_logic);
end component;
    signal Cout1, Cout2, Cout3 : std_logic;
begin
full_adder1: full_adder port map( A(0), B(0), Cin, Sout(0), Cout1 );
full_adder2: full_adder port map( A(1), B(1), Cout1, Sout(1), Cout2 );
full_adder3: full_adder port map( A(2), B(2), Cout2, Sout(2), Cout3 );
full_adder4: full_adder port map( A(3), B(3), Cout3, Sout(3), Cout );
end parallel_adder4_struct;

