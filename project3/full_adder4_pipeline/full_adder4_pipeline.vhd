library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder4_pipeline is
    port(
        A, B        : in std_logic_vector(3 downto 0);
        clk, Cin    : in std_logic;
        S           : out std_logic_vector(3 downto 0);
        Cout        : out std_logic);
end full_adder4_pipeline;

architecture full_adder4_pipeline_struct of full_adder4_pipeline is
component full_adder is
    port(
        A, B, Cin   : in std_logic;
        clk         : in std_logic;
        S, Cout     : out std_logic);
end component;
    signal A_reg_1, B_reg_1 : std_logic_vector(2 downto 0);
    signal A_reg_2, B_reg_2 : std_logic_vector(1 downto 0);
    signal A_reg_3, B_reg_3 : std_logic;

    signal s_reg_1 : std_logic;
    signal s_reg_2 : std_logic_vector(1 downto 0);
    signal s_reg_3 : std_logic_vector(2 downto 0);

    signal S_reg    : std_logic_vector(3 downto 0);
    signal Cout_reg : std_logic;

    signal Cout1, Cout2, Cout3: std_logic;
begin
    full_adder1: full_adder port map (A(0), B(0), Cin, clk, s_reg_1, Cout1);
    full_adder2: full_adder port map (A_reg_1(0), B_reg_1(0), Cout1, clk, s_reg_2(1), Cout2);
    full_adder3: full_adder port map (A_reg_2(0), B_reg_2(0), Cout2, clk, s_reg_3(2), Cout3);
    full_adder4: full_adder port map (A_reg_3, B_reg_3, Cout3, clk, S_reg(3), Cout_reg);

add: process(clk)
begin
    if rising_edge(clk) then
        A_reg_1(2 downto 0) <= A(3 downto 1);
        B_reg_1(2 downto 0) <= B(3 downto 1);
        
        A_reg_2(1 downto 0) <= A_reg_1(2 downto 1);
        B_reg_2(1 downto 0) <= B_reg_1(2 downto 1);
        s_reg_2(0) <= s_reg_1;
        
        A_reg_3 <= A_reg_2(1);
        B_reg_3 <= B_reg_2(1);
        s_reg_3(1 downto 0) <= s_reg_2(1 downto 0);
        
        S_reg(2 downto 0) <= s_reg_3(2 downto 0);
    end if;
end process;
Cout <= Cout_reg;
S <= S_reg;
end full_adder4_pipeline_struct;
