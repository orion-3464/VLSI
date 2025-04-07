library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ctrl_unit is
    port (
        clk, rst, valid_in          : in std_logic;
        rom_address, ram_address    : out std_logic_vector(2 downto 0);
        we, en                      : out std_logic;
        mac_init, valid_out         : out std_logic);
end ctrl_unit;

architecture ctrl_unit_arch of ctrl_unit is
    signal count        : unsigned(2 downto 0) := "111";
    signal is_reseted   : std_logic := '0';
begin
    control: process (clk,rst)
    begin
        if rst = '0' then
            count <= "111";
            en <= '0';
            we <= '0';
            mac_init <= '0';
            is_reseted <= '1';
            valid_out <= '0';
            
        elsif rising_edge(clk) then
            if valid_in = '1' then
                we <= '1';
                count <= count - 1;
                mac_init <= '0';
            elsif valid_in = '0' then
                we <= '0';
                mac_init <= '1';
            end if;
            
            if count = 0 then
                mac_init <= '1';
                count <= "111";
            elsif (count < 7 and count > 0) then
                count <= count - 1;
            end if;
            
            if count = 4 then 
                is_reseted <= '0';
            end if;
            
            if (count = "110" and is_reseted = '0') then
                valid_out <= '1';
            else
                valid_out <= '0';
            end if;
                            
            ram_address <= std_logic_vector(7-count);
            rom_address <= std_logic_vector(7-count);
            en <= '1';
        end if;
    end process;              
end ctrl_unit_arch;
