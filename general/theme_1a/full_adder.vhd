library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
    port ( a, b, cin : in std_logic;
           s, cout : out std_logic);
end full_adder;

architecture full_adder_arch of full_adder is
begin
    s <= a xor b xor cin;
    cout <= ((a or b) and cin) or (a and b);
end full_adder_arch;

