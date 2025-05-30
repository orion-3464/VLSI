library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity csa_tree is
    port (
        A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15 : in std_logic_vector(11 downto 0);
        clk, rst    : in std_logic;
        S, C        : out std_logic_vector(17 downto 0));
end csa_tree;

architecture csa_tree_arch of csa_tree is
    component csa is
    generic ( N : integer := 12 );

    port (
        A0, A1, A2 : in std_logic_vector(N-1 downto 0);
        s, c       : out std_logic_vector(N downto 0));
    end component;
    
    component reg is
    generic ( N : integer := 12 );
    
    port(
        clk    : in std_logic;
        rst    : in std_logic; 
        wr_en  : in std_logic;
        D      : in std_logic_vector(N-1 downto 0);
        Q      : out std_logic_vector(N-1 downto 0));
    end component;
    
    -- level 1
    signal s1, c1, s2, c2, s3, c3, s4, c4, s5, c5                       : std_logic_vector(12 downto 0);
    signal s1_o, c1_o, s2_o, c2_o, s3_o, c3_o, s4_o, c4_o, s5_o, c5_o   : std_logic_vector(12 downto 0);
    signal A15_1                                                        : std_logic_vector(12 downto 0);
    -- level 2
    signal s6, c6, s7, c7, s8, c8               : std_logic_vector(13 downto 0);
    signal s6_o, c6_o, s7_o, c7_o, s8_o, c8_o   : std_logic_vector(13 downto 0);
    signal A15_2, c5_o2                         : std_logic_vector(13 downto 0);
    -- level 3
    signal s9, c9, s10, c10             : std_logic_vector(14 downto 0);
    signal s9_o, c9_o, s10_o, c10_o     : std_logic_vector(14 downto 0);
    signal A15_3, c5_o3                 : std_logic_vector(14 downto 0);
    -- level 4
    signal s11, c11, s12, c12             : std_logic_vector(15 downto 0);
    signal s11_o, c11_o, s12_o, c12_o     : std_logic_vector(15 downto 0);
    -- level 5
    signal s13, c13         : std_logic_vector(16 downto 0);
    signal s13_o, c13_o     : std_logic_vector(16 downto 0);
    signal c12_o5           : std_logic_vector(16 downto 0);
    -- level 6
    -- output
begin
    -- level 1
    csa1: csa
    generic map ( N => 12 )
    port map ( A0 => A0, A1 => A1, A2 => A2, s => s1, c => c1 );
    reg_s1: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s1, Q => s1_o);
    reg_c1: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c1, Q => c1_o);
    
    csa2: csa
    generic map ( N => 12 )
    port map ( A0 => A3, A1 => A4, A2 => A5, s => s2, c => c2 );
    reg_s2: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s2, Q => s2_o);
    reg_c2: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c2, Q => c2_o);
    
    csa3: csa
    generic map ( N => 12 )
    port map ( A0 => A6, A1 => A7, A2 => A8, s => s3, c => c3 );
    reg_s3: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s3, Q => s3_o);
    reg_c3: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c3, Q => c3_o);
    
    csa4: csa
    generic map ( N => 12 )
    port map ( A0 => A9, A1 => A10, A2 => A11, s => s4, c => c4 );
    reg_s4: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s4, Q => s4_o);
    reg_c4: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c4, Q => c4_o);
    
    csa5: csa
    generic map ( N => 12 )
    port map ( A0 => A12, A1 => A13, A2 => A14, s => s5, c => c5 );
    reg_s5: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s5, Q => s5_o);
    reg_c5: reg
    generic map ( N => 13 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c5, Q => c5_o);
    
    -- level 2
    csa6: csa
    generic map ( N => 13 )
    port map ( A0 => s1_o, A1 => c1_o, A2 => s2_o, s => s6, c => c6 );
    reg_s6: reg
    generic map ( N => 14 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s6, Q => s6_o);
    reg_c6: reg
    generic map ( N => 14 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c6, Q => c6_o);
    
    csa7: csa
    generic map ( N => 13 )
    port map ( A0 => c2_o, A1 => s3_o, A2 => c3_o, s => s7, c => c7 );
    reg_s7: reg
    generic map ( N => 14 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s7, Q => s7_o);
    reg_c7: reg
    generic map ( N => 14 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c7, Q => c7_o);
    
    csa8: csa
    generic map ( N => 13 )
    port map ( A0 => s4_o, A1 => c4_o, A2 => s5_o, s => s8, c => c8 );
    reg_s8: reg
    generic map ( N => 14 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s8, Q => s8_o);
    reg_c8: reg
    generic map ( N => 14 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c8, Q => c8_o);
    
    -- level 3
    csa9: csa
    generic map ( N => 14 )
    port map ( A0 => s6_o, A1 => c6_o, A2 => s7_o, s => s9, c => c9 );
    reg_s9: reg
    generic map ( N => 15 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s9, Q => s9_o);
    reg_c9: reg
    generic map ( N => 15 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c9, Q => c9_o);
    
    csa10: csa
    generic map ( N => 14 )
    port map ( A0 => c7_o, A1 => s8_o, A2 => c8_o, s => s10, c => c10 );
    reg_s10: reg
    generic map ( N => 15 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s10, Q => s10_o);
    reg_c10: reg
    generic map ( N => 15 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c10, Q => c10_o);
    
    -- level 4
    csa11: csa
    generic map ( N => 15 )
    port map ( A0 => s9_o, A1 => c9_o, A2 => s10_o, s => s11, c => c11 );
    reg_s11: reg
    generic map ( N => 16 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s11, Q => s11_o);
    reg_c11: reg
    generic map ( N => 16 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c11, Q => c11_o);
    
    csa12: csa
    generic map ( N => 15 )
    port map ( A0 => c10_o, A1 => c5_o3, A2 => A15_3, s => s12, c => c12 ); 
    reg_s12: reg
    generic map ( N => 16 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s12, Q => s12_o);
    reg_c12: reg
    generic map ( N => 16 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c12, Q => c12_o);
     
    -- level 5
    csa13: csa
    generic map ( N => 16 )
    port map ( A0 => s11_o, A1 => c11_o, A2 => s12_o, s => s13, c => c13 );
    reg_s13: reg
    generic map ( N => 17 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => s13, Q => s13_o);
    reg_c13: reg
    generic map ( N => 17 )
    port map ( clk => clk, rst => rst, wr_en => '1', D => c13, Q => c13_o);
    
    -- level 6
    csa14: csa
    generic map ( N => 17 )
    port map ( A0 => s13_o, A1 => c13_o, A2 => c12_o5, s => S, c => C );
    
    pipeline: process (clk, rst)
    begin
        if rising_edge(clk) then
            A15_1 <= '0' & A15;
            A15_2 <= '0' & A15_1;
            A15_3 <= '0' & A15_2;
            
            c5_o2 <= '0' & c5_o;
            c5_o3 <= '0' & c5_o2;
            
            c12_o5 <= '0' & c12_o;
        end if;
    end process;
end csa_tree_arch;

