library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ctrl_unit_tb is
--  Port ( );
end ctrl_unit_tb;

architecture ctrl_unit_tb_arch of ctrl_unit_tb is
    component ctrl_unit is
        port (
            clk, rst, valid_in          : in std_logic;
            rom_address, ram_address    : out std_logic_vector(2 downto 0);
            mac_init, we, en            : out std_logic);
    end component;

    signal clk, valid_in, we, en                : std_logic := '0';
    signal rst, mac_init                        : std_logic := '1';
    signal rom_address, ram_address             : std_logic_vector(2 downto 0) := "000";
     
    constant clk_period : time := 20 ns;      
begin
uut: ctrl_unit port map ( clk, rst, valid_in, rom_address, ram_address, mac_init, we, en );

clock: process
begin
    clk <= '1';
    wait for clk_period / 2;
    
    clk <= '0';
    wait for clk_period / 2;
end process;

testing: process
begin
    rst <= '1';
    valid_in <= '1';
    
    wait for clk_period;

    for i in 0 to 6 loop
        rst <= '1';
        valid_in <= '0';
        wait for clk_period;
    end loop;
    
    wait for clk_period;
    wait for clk_period;
    wait for clk_period;
    rst <= '0';
    wait for clk_period;
    rst <= '1';
    wait for clk_period;
    wait for clk_period;
    
    std.env.stop;
end process;
end ctrl_unit_tb_arch;

