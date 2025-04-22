library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff is
    port(
        clk, rst    : in std_logic;
        wr_en       : in std_logic; 
        D           : in std_logic_vector(7 downto 0);
        Q           : out std_logic_vector(7 downto 0)
    );
end dff;

architecture dff_arch of dff is
begin
    dff: process(clk, rst)
    begin
        if rst = '0' then 
            Q <= (others => '0');
        elsif rising_edge(clk) then 
            if wr_en = '1' then        
                Q <= D;
            end if;
        end if;
    end process;
end dff_arch;

