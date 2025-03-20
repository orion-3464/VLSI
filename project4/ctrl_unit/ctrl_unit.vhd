library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ctrl_unit is
    port (
        clk, rst, valid_in          : in std_logic;
        rom_address, ram_address    : out std_logic_vector(2 downto 0);
        mac_init, we, en            : out std_logic);
end ctrl_unit;

architecture ctrl_unit_arch of ctrl_unit is
    signal count : unsigned(2 downto 0) := "000";    
begin
    control: process (clk,rst)
    begin
        if rst = '0' then
            count <= "000";
            en <= '0';
            we <= '0';
            mac_init <= '0';
            
        elsif rising_edge(clk) then
            if count = 7 then
                mac_init <= '0';
                if valid_in = '1' then
                    we <= '1';
                else
                    we <= '0';
                end if;
                count <= "000";
            else
                mac_init <= '1';
                we <= '0';
                count <= count + 1;
            end if;
        
            ram_address <= std_logic_vector(7-count);
            rom_address <= std_logic_vector(count);
            en <= '1';
        end if;
    end process;
end ctrl_unit_arch;

