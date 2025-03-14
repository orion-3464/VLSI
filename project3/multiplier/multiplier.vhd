library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity multiplier is
    port(
        A, B    : in std_logic_vector(3 downto 0);
        clk     : in std_logic;
        Mout    : out std_logic_vector(7 downto 0));
end multiplier;

architecture multiplier_struct of multiplier is
    component full_adder is
        port(
            A, B, Cin   : in std_logic;
            clk         : in std_logic;
            S, Cout     : out std_logic);
    end component;
    
    signal AcaseB0, AcaseB1, AcaseB2, AcaseB3   : std_logic_vector(3 downto 0);
    signal Cout1, Cout2, Cout3, Cout4, Cout5           : std_logic_vector(3 downto 0);    
    signal Sout1, Sout2, Sout3, Sout4, Sout5           : std_logic_vector(3 downto 0);
    signal Sreg1                                : std_logic;
    signal Sreg2                                : std_logic_vector(1 downto 0);
    signal Sreg3                                : std_logic_vector(2 downto 0);
    signal Sreg4                                : std_logic_vector(3 downto 0);
    
    signal Ain1, Bin1, Ain2, Bin2, Ain3, Bin3          : std_logic_vector(3 downto 0);
begin
    fa11: full_adder port map (AcaseB0(0), '0', '0', clk, Sout1(0), Cout1(0));
    fa12: full_adder port map (AcaseB0(1), '0', '0', clk, Sout1(1), Cout1(1));
    fa13: full_adder port map (AcaseB0(2), '0', '0', clk, Sout1(2), Cout1(2));
    fa14: full_adder port map (AcaseB0(3), '0', '0', clk, Sout1(3), Cout1(3));
        
    fa21: full_adder port map (AcaseB1(0), Sout1(1), Cout1(0), clk, Sout2(0), Cout2(0));
    fa22: full_adder port map (AcaseB1(1), Sout1(2), Cout1(1), clk, Sout2(1), Cout2(1));
    fa23: full_adder port map (AcaseB1(2), Sout1(3), Cout1(2), clk, Sout2(2), Cout2(2));
    fa24: full_adder port map (AcaseB1(3), '0', Cout1(3), clk, Sout2(3), Cout2(3));
    
    fa31: full_adder port map (AcaseB2(0), Sout2(1), Cout2(0), clk, Sout3(0), Cout3(0));
    fa32: full_adder port map (AcaseB2(1), Sout2(2), Cout2(1), clk, Sout3(1), Cout3(1));
    fa33: full_adder port map (AcaseB2(2), Sout2(3), Cout2(2), clk, Sout3(2), Cout3(2));
    fa34: full_adder port map (AcaseB2(3), '0', Cout2(3), clk, Sout3(3), Cout3(3));
    
    fa41: full_adder port map (AcaseB3(0), Sout3(1), Cout3(0), clk, Sout4(0), Cout4(0));
    fa42: full_adder port map (AcaseB3(1), Sout3(2), Cout3(1), clk, Sout4(1), Cout4(1));
    fa43: full_adder port map (AcaseB3(2), Sout3(3), Cout3(2), clk, Sout4(2), Cout4(2));
    fa44: full_adder port map (AcaseB3(3), '0', Cout3(3), clk, Sout4(3), Cout4(3));    
    
    mult: process(clk)
    begin
        if rising_edge(clk) then
            if B(0) = '0' then
                AcaseB0 <= "0000";
            else
                AcaseB0 <= A;
            end if;
            
            Ain1 <= A;
            Bin1 <= B;
            Sreg1 <= Sout1(0);
            
            if Bin1(1) = '0' then
                AcaseB1 <= "0000";
            else
                AcaseB1 <= Ain1;
            end if; 
            
            Ain2 <= Ain1;
            Bin2 <= Bin1;
            Sreg2 <= Sout2(0) & Sreg1;
            
            if Bin2(2) = '0' then
                AcaseB2 <= "0000";
            else
                AcaseB2 <= Ain2;
            end if;
            
            Ain3 <= Ain2;
            Bin3 <= Bin2;
            Sreg3 <= Sout3(0) & Sreg2;
            
            if Bin3(3) = '0' then
                AcaseB3 <= "0000";
            else
                AcaseB3 <= Ain3;
            end if;
            
            Sout5 <= std_logic_vector(unsigned(Cout4) + unsigned('0' & Sout4(3 downto 1)));
            Sreg4 <= Sout4(0) & Sreg3;
        end if;
    end process;
    
    Mout <= Sout5 & Sreg4;
end multiplier_struct;

