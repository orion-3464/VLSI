library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
    port(
        A, B, Cin   : in std_logic;
        clk         : in std_logic;
        S, Cout     : out std_logic);
end full_adder;

architecture full_adder_behavioral of full_adder is

begin
full_adder: process(clk)
begin
    if rising_edge(clk) then
        S <= (A xor B) xor Cin;
        Cout <= (Cin and (A xor B)) or (A and B);
    end if;
end process;

end full_adder_behavioral;

