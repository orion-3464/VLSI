library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mac is
    port (
        mac_en         :   in std_logic;
        mac_init       :   in std_logic;
        clk            :   in std_logic;
        rst            :   in std_logic;
        h, x           :   in std_logic_vector(7 downto 0);
        mac_out        :   out std_logic_vector(18 downto 0));
end mac;    

architecture mac_arch of mac is
    signal a : std_logic_vector(18 downto 0) := (others => '0');
begin
    mac: process (clk, rst)
        variable product : unsigned(18 downto 0);
    begin
        if rst = '0' then
            a <= (others => '0');
        elsif rising_edge(clk) then
            if mac_en = '1' then
                product := resize(unsigned(h)*unsigned(x), 19);
                
                if mac_init = '1' then
                    a <= std_logic_vector(unsigned(a) + product);
                else
                    a <= std_logic_vector(product);   
                end if;
            else 
                a <= a;    
            end if;             
        end if;
    end process;
    mac_out <= a;
end mac_arch;
