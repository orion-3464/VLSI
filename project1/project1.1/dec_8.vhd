ilibrary IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dec_8 is
    port(
        enc     : in std_logic_vector(2 downto 0);
        dec     : out std_logic_vector(7 downto 0));
end dec_8;

architecture dec_8_dataflow of dec_8 is
begin
with enc select
    dec <= "00000001" when "000",
           "00000010" when "001",
           "00000100" when "010",
           "00001000" when "011",
           "00010000" when "100",
           "00100000" when "101",
           "01000000" when "110",
           "10000000" when "111",
           "00000000" when others;
end dec_8_dataflow;

architecture dec_8_behavioral of dec_8 is
begin 
dec8 : process(enc) is
    begin
        case(enc) is
            when "000" => dec <= "00000001";
            when "001" => dec <= "00000010";
            when "010" => dec <= "00000100";
            when "011" => dec <= "00001000";
            when "100" => dec <= "00010000";
            when "101" => dec <= "00100000";
            when "110" => dec <= "01000000";
            when "111" => dec <= "10000000";
            when others => dec <= "00000000";
        end case;
    end process dec8;
end dec_8_behavioral;
