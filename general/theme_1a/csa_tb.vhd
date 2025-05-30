library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity csa_tb is
--  Port ( );
end csa_tb;

architecture csa_tb_arch of csa_tb is
    component csa is
        generic ( N : integer := 12 );
    
        port (
            A0, A1, A2 : in std_logic_vector(N-1 downto 0);
            s, c       : out std_logic_vector(N downto 0));
    end component;
    
    signal clk          : std_logic;
    signal a0, a1, a2   : std_logic_vector(11 downto 0);
    signal s, c         : std_logic_vector(12 downto 0);
    
    constant clk_period : time := 20ns;
    
begin
    uut: csa
    port map ( a0, a1, a2, s, c);

    clock: process
    begin
        clk <= '1';
        wait for clk_period / 2;
        
        clk <= '0';
        wait for clk_period / 2;
    end process;
    
    testing: process
    begin
    a0 <= "000000000001";
    a1 <= "000000000001";
    a2 <= "000000000001";
    
    wait for clk_period;
    
    a0 <= "111111111111";
    a1 <= "111111111111";
    a2 <= "111111111111";
    
    wait for clk_period;
    
    end process;
end csa_tb_arch;

