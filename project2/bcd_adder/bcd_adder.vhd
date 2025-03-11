library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_adder is
    Port ( A, B             : in std_logic_vector(3 downto 0);
           Output           : out std_logic_vector(3 downto 0);
           Cin              : in std_logic;    
           Cout             : out std_logic);
end bcd_adder;

architecture bcd_adder_struct of bcd_adder is
    component parallel_adder4 is
        port(
            A, B        : in std_logic_vector(3 downto 0);
            Cin         : in std_logic;
            Sout        : out std_logic_vector(3 downto 0);
            Cout        : out std_logic);
    end component;
    
    signal sum_bin              : std_logic_vector(3 downto 0);
    signal C_adder1             : std_logic;
    signal Cout_n               : std_logic;
    signal AND1, AND2           : std_logic;
    signal add2_arg2            : std_logic_vector(3 downto 0);
begin
    par_adder1: parallel_adder4 port map (A, B, Cin, sum_bin, C_adder1);
    
    AND1 <= sum_bin(1) and sum_bin(3);
    AND2 <= sum_bin(2) and sum_bin(3);
    Cout_n <= AND1 or AND2 or C_adder1;
    add2_arg2 <= '0' & Cout_n & Cout_n & '0';
    
    par_adder2: parallel_adder4 port map (sum_bin, add2_arg2,'0',Output,Cout);
    

end bcd_adder_struct;
