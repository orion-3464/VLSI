library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity count3 is
    port( clk, resetn, count_en, dir    : in std_logic;
          sum                           : out std_logic_vector(2 downto 0);
          modulo                        : in std_logic_vector(2 downto 0);
          cout                          : out std_logic);
end;

architecture rtl_nolimit of count3 is
    signal count: std_logic_vector(2 downto 0); 
begin
process(clk, resetn)
begin
    if resetn='0' then
    -- Κώδικας για την περίπτωση του reset (ενεργό χαμηλά)
        count <= (others=>'0');
    elsif clk'event and clk='1' then
        if count_en='1' then
        -- Μέτρηση μόνο αν count_en = 1            
            count <= std_logic_vector(unsigned(count)+1);
            if unsigned(count) >= unsigned(modulo) then
                count <= "000";
            end if;
        end if;
    end if;
end process;

-- Ανάθεση τιμών στα σήματα εξόδου
sum <= count;
cout <= '1' when unsigned(count)=7 and count_en='1' else '0';
end rtl_nolimit;

--architecture rtl_limit of count3 is
--    signal count : std_logic_vector(2 downto 0);
--begin
--process(clk, resetn)
--begin
--    if resetn='0' then
--    -- Ασύγχρονος μηδενισμός
--        count <= (others=>'0');
--    elsif clk'event and clk='1' then
--        if count_en = '1' then
--        -- Μέτρηση μόνο αν count_en='1'
--            if unsigned(count)/=7 then
--                -- Αυξάνουμε το μετρητή μόνο αν
--                -- δεν είναι 7
--                count <= std_logic_vector(unsigned(count)+1);
--            else
--                -- Αλλιώς τον μηδενίζουμε
--                count<=(others=>'0');
--            end if;
--        end if;
--    end if;
--end process;
--sum<= count;
--cout <= '1' when unsigned(count)=7 and count_en='1' else '0';
--end rtl_limit;
