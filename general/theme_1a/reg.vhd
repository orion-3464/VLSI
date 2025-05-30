library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg is
    generic ( N : integer := 12 );
    
    port(
        clk    : in std_logic;
        rst    : in std_logic; 
        wr_en  : in std_logic;
        D      : in std_logic_vector(N downto 0);
        Q      : out std_logic_vector(N downto 0));
end reg;

architecture reg_arch of reg is
begin
    process(clk, rst)
    begin
        if rst = '0' then
            Q <= (others => '0');
        elsif rising_edge(clk) then
            if wr_en = '1' then
                Q <= D;
            end if;
        end if;
    end process;
end reg_arch;

