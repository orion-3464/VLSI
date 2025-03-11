library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
    port(
        A_in, B_in, Cin     : in std_logic;
        S_out, Cout         : out std_logic);
end full_adder;

architecture full_adder_structural of full_adder is
component half_adder is
    port(
        A, B    : in std_logic;
        S, C    : out std_logic);
end component;
    signal C_input, C_out1, S_out1, C_out2, S_out2 : std_logic;
begin
half_adder1: half_adder port map( A_in, B_in, S_out1, C_out1 );
half_adder2: half_adder port map( S_out1, Cin, S_out2, C_out2 );

S_out <= S_out2;
Cout <= C_out1 or C_out2;
end full_adder_structural;
