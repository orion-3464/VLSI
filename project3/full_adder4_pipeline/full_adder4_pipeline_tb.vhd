library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder4_pipeline_tb is
--  Port ( );
end full_adder4_pipeline_tb;

architecture full_adder4_pipeline_tb_arch of full_adder4_pipeline_tb is
component full_adder4_pipeline is
    port(
        A, B        : in std_logic_vector(3 downto 0);
        clk, Cin    : in std_logic;
        S           : out std_logic_vector(3 downto 0);
        Cout        : out std_logic);
end component;
    signal A, B, S          : std_logic_vector(3 downto 0) := "0000";
    signal clk, Cin, Cout   : std_logic := '0';
begin
uut: full_adder4_pipeline port map (A, B, clk, Cin, S, Cout);

testing: process
begin
    -- case 1
    clk <= '1';
    A <= "0000";
    B <= "0000";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    -- case 2
    clk <= '1';
    A <= "0010";
    B <= "0001";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    -- case 3
    clk <= '1';
    A <= "0011";
    B <= "0101";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    -- case 4
    clk <= '1';
    A <= "0111";
    B <= "0111";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    -- case 5
    clk <= '1';
    A <= "1001";
    B <= "0100";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    -- case 6
    clk <= '1';
    A <= "1100";
    B <= "0011";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    -- case 7
    clk <= '1';
    A <= "0101";
    B <= "0101";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    -- case 8
    clk <= '1';
    A <= "0010";
    B <= "1000";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    -- case 9
    clk <= '1';
    A <= "1110";
    B <= "1110";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    -- case 10
    clk <= '1';
    A <= "1111";
    B <= "1111";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    
    for index in 0 to 3 loop
    clk <= '1';
    A <= "0000";
    B <= "0000";
    Cin <= '0';
    
    wait for 10 ns;
    
    clk <= '0';
    wait for 10 ns;
    end loop;
    std.env.stop;
end process;
end full_adder4_pipeline_tb_arch;

