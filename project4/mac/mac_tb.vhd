library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mac_tb is
--  Port ( );
end mac_tb;

architecture mac_tb_arch of mac_tb is
    component mac is
        port (
            mac_init       :   in std_logic;
            clk            :   in std_logic;
            rst            :   in std_logic;
            h, x           :   in std_logic_vector(7 downto 0);
            mac_out        :   out std_logic_vector(19 downto 0));
    end component;
    
    signal mac_init, clk, rst : std_logic := '0';
    signal h, x               : std_logic_vector(7 downto 0) := (others => '0');
    signal mac_out            : std_logic_vector(19 downto 0) := (others => '0'); 
      
    constant clk_period: time := 20 ns;
begin
uut: mac port map ( mac_init, clk, rst, h, x, mac_out );

clock: process
begin
    clk <= '1';
    wait for clk_period / 2;
    
    clk <= '0';
    wait for clk_period / 2;
end process;

testing: process 
begin

    for i in 0 to 6 loop
        mac_init <= '1';
        rst <= '1';
        
        h <= std_logic_vector(to_unsigned(i, 8));
        x <= std_logic_vector(to_unsigned(i, 8));
        
        wait for clk_period;
    end loop;
    
    mac_init <= '0';
    rst <= '1';
    
    h <= "00000010";
    x <= "00000010";
    
    wait for clk_period;
    
    for i in 0 to 6 loop
        mac_init <= '1';
        rst <= '1';
        
        h <= std_logic_vector(to_unsigned(i, 8));
        x <= std_logic_vector(to_unsigned(i, 8));
        
        wait for clk_period;
    end loop;
    
    mac_init <= '1';
    rst <= '0';
    
    h <= "00000010";
    x <= "00000010";
    
    wait for clk_period;
    
    wait for clk_period;
    
    std.env.stop;
end process;
end mac_tb_arch;

