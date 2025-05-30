library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity full_adder_tb is
--  Port ( );
end full_adder_tb;

architecture full_adder_tb_arch of full_adder_tb is

    component full_adder is
        port ( clk, a, b, cin : in std_logic;
               s, cout : out std_logic);
    end component;
    
    signal clk, a, b, cin, s, cout : std_logic := '0';
    
    constant clk_period    : time := 20 ns;
    
begin
    uut: full_adder port map ( clk, a, b, cin, s, cout);

    clock: process
    begin
        clk <= '1';
        wait for clk_period / 2;
        
        clk <= '0';
        wait for clk_period / 2;
    end process;
    
    testing: process
    begin
        cin <= '0';
        a <= '0';
        b <= '0';
        wait for clk_period;
        
        cin <= '1';
        a <= '0';
        b <= '0';
        wait for clk_period;
        
        cin <= '0';
        a <= '1';
        b <= '0';
        wait for clk_period;
        
        cin <= '1';
        a <= '1';
        b <= '0';
        wait for clk_period;
        
        cin <= '0';
        a <= '0';
        b <= '1';
        wait for clk_period;
        
        cin <= '1';
        a <= '0';
        b <= '1';
        wait for clk_period;
        
        cin <= '0';
        a <= '1';
        b <= '1';
        wait for clk_period;
        
        cin <= '1';
        a <= '1';
        b <= '1';
        wait for clk_period;
    
        std.env.stop;
    end process;
end full_adder_tb_arch;

