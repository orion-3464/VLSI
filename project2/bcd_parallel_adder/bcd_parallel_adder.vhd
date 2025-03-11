library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_parallel_adder is
  Port ( A_par, B_par   : in std_logic_vector(15 downto 0);
         Output_par     : out std_logic_vector(15 downto 0);
         Cout_par       : out std_logic
         );
end bcd_parallel_adder;

architecture bcd_parallel_adder_arch of bcd_parallel_adder is
    component bcd_adder is
    Port ( A, B     : in std_logic_vector(3 downto 0);
           Output   : out std_logic_vector(3 downto 0);
           Cin      : in std_logic;
           Cout     : out std_logic);
    end component;
    
    signal Cout_1, Cout_2, Cout_3               : std_logic;
begin
    bcd_adder1: bcd_adder port map (A_par(3 downto 0),B_par(3 downto 0),Output_par(3 downto 0),'0',Cout_1);
    bcd_adder2: bcd_adder port map (A_par(7 downto 4),B_par(7 downto 4),Output_par(7 downto 4),Cout_1,Cout_2);
    bcd_adder3: bcd_adder port map (A_par(11 downto 8),B_par(11 downto 8),Output_par(11 downto 8),Cout_2,Cout_3);
    bcd_adder4: bcd_adder port map (A_par(15 downto 12),B_par(15 downto 12),Output_par(15 downto 12),Cout_3, Cout_par);
end bcd_parallel_adder_arch;
