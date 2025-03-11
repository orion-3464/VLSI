library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_adder_tb is
--  Port ( );
end bcd_adder_tb;

architecture bcd_adder_tb_arch of bcd_adder_tb is
    component bcd_adder is
        Port ( A, B     : in std_logic_vector(3 downto 0);
               Output   : out std_logic_vector(3 downto 0);
               Cin      : in std_logic;
               Cout     : out std_logic
        );
    end component;
    
    signal A,B,Output : std_logic_vector(3 downto 0);
    signal Cin        : std_logic := '0';
    signal Cout       : std_logic;
begin
    uut: bcd_adder port map (A,B,Output,Cin,Cout);

    testing : process
    begin
        A <= "0000";
        B <= "0000";
        
        wait for 10ns;
        
        A <= "0001";
        B <= "0000";
        
        wait for 10ns;
        
        A <= "0001";
        B <= "0001";
        
        wait for 10ns;
        
        A <= "0011";
        B <= "0001";
        
        wait for 10ns;
        
        A <= "0011";
        B <= "0011";
        
        wait for 10ns;
        
        A <= "0101";
        B <= "0100";
        
        wait for 10ns;
        
        A <= "0110";
        B <= "0011";
        
        wait for 10ns;
        
        A <= "0101";
        B <= "0101";
        
        wait for 10ns;
        
        A <= "0111";
        B <= "0111";
        
        wait for 10ns;
        
        A <= "1010";
        B <= "1010";
        
        wait for 10ns;
        
        A <= "1010";
        B <= "1111";
        
        wait for 10ns;
        
        A <= "1111";
        B <= "1111";
        
        wait for 10ns;
        --wait;
        std.env.stop;
    end process;    
end bcd_adder_tb_arch;
