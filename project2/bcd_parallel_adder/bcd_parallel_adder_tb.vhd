library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_parallel_adder_tb is
--  Port ( );
end bcd_parallel_adder_tb;

architecture bcd_parallel_adder_tb_arch of bcd_parallel_adder_tb is
  component bcd_parallel_adder is
    Port (   A_par, B_par   : in std_logic_vector(15 downto 0);
             Output_par     : out std_logic_vector(15 downto 0);
             Cout_par       : out std_logic
         );
    end component;
    
    signal A_par,B_par,Output_par   : std_logic_vector(15 downto 0);
    signal Cout_par                 : std_logic;
begin
    bcd_parallel_adder1: bcd_parallel_adder port map(A_par,B_par,Output_par,Cout_par);

    testing: process
    begin
        A_par <= X"0000";
        B_par <= X"0000";
        
        wait for 10 ns;
        
        A_par <= X"0050";
        B_par <= X"0001";
        
        wait for 10 ns;
        
        A_par <= X"0800";
        B_par <= X"0020";
        
        wait for 10 ns;
        
        A_par <= X"0E15";
        B_par <= X"0F30";
        
        wait for 10 ns;
        
        A_par <= X"5000";
        B_par <= X"0A00";
        
        wait for 10 ns;
        
        A_par <= X"FEDC";
        B_par <= X"BA98";
        
        wait for 10 ns;
        
        A_par <= X"7654";
        B_par <= X"3210";
        
        wait for 10 ns;
        
        A_par <= X"0001";
        B_par <= X"0001";
        
        wait for 10 ns;
        
        A_par <= X"9000";
        B_par <= X"9000";
        
        wait for 10 ns;
        
        A_par <= X"FFFF";
        B_par <= X"FFFF";
        
        wait for 10 ns;
        std.env.stop;
    end process;
end bcd_parallel_adder_tb_arch;
