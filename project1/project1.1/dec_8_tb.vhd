library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dec_8_tb is
    
end dec_8_tb;

architecture dec_8_tb_arch of dec_8_tb is
component dec_8 is
    port(
        enc     : in std_logic_vector(2 downto 0);
        dec     : out std_logic_vector(7 downto 0));
end component;
-- declarations of signals
    signal input : std_logic_vector(2 downto 0);
    signal output : std_logic_vector(7 downto 0);
begin
uut: dec_8 port map (
    enc => input,
    dec => output);

testing: process
begin
    input <= "000";
    wait for 10 us;
    input <= "001";
    wait for 10 us;
    input <= "010";
    wait for 10 us;
    input <= "011";
    wait for 10 us;
    input <= "100";
    wait for 10 us;
    input <= "101";
    wait for 10 us;
    input <= "110";
    wait for 10 us;
    input <= "111";
    wait for 10 us;
    wait;
end process;
end dec_8_tb_arch;
