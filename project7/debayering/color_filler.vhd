library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity color_filler is
    port(
        clk, rst, en                    : in std_logic;
        state                           : in std_logic_vector(1 downto 0);
        tile00, tile01, tile02          : in std_logic_vector(7 downto 0);
        tile10, tile11, tile12          : in std_logic_vector(7 downto 0);
        tile20, tile21, tile22          : in std_logic_vector(7 downto 0);
        up_right, down_left, down_right : in std_logic;
        left, right, down               : in std_logic;
        
        valid_out                       : out std_logic;
        r, g, b                         : out std_logic_vector(7 downto 0));
end color_filler;

architecture color_filer_arch of color_filler is
    signal r_reg, g_reg, b_reg : std_logic_vector(7 downto 0) := (others => '0');
    
    constant GBRG : std_logic_vector(1 downto 0) := "00";
    constant GRBG : std_logic_vector(1 downto 0) := "01";
    constant BGGR : std_logic_vector(1 downto 0) := "10";
    constant RGGB : std_logic_vector(1 downto 0) := "11";
begin
    filtering: process (clk, rst)
        -- buffers to avoid overflow
        variable sum2 : unsigned(8 downto 0);
        variable sum4 : unsigned(9 downto 0);
    begin
        if rst = '0' then
            valid_out <= '0';
            r_reg <= (others => '0');
            g_reg <= (others => '0');
            b_reg <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then
                valid_out <= '1';
                case state is
                    when GBRG =>
                        if down_right = '1' then
                            sum2 := resize(unsigned(tile12), 9);
                            r_reg <= std_logic_vector(sum2(8 downto 1));
                            
                            g_reg <= tile11;
                            
                            sum2 := resize(unsigned(tile21), 9);
                            b_reg <= std_logic_vector(sum2(8 downto 1));
                        elsif right = '1' then 
                            sum2 := resize(unsigned(tile12), 9);
                            r_reg <= std_logic_vector(sum2(8 downto 1));
                            
                            g_reg <= tile11;
                            
                            sum2 := resize(unsigned(tile01), 9) + unsigned(tile21);
                            b_reg <= std_logic_vector(sum2(8 downto 1));
                        elsif down = '1' then
                            sum2 := resize(unsigned(tile10), 9) + unsigned(tile12);
                            r_reg <= std_logic_vector(sum2(8 downto 1));
                            
                            g_reg <= tile11;
                            
                            sum2 := resize(unsigned(tile21), 9);
                            b_reg <= std_logic_vector(sum2(8 downto 1));
                        else 
                            sum2 := resize(unsigned(tile10), 9) + unsigned(tile12);
                            r_reg <= std_logic_vector(sum2(8 downto 1));
                            
                            g_reg <= tile11;
                            
                            sum2 := resize(unsigned(tile01), 9) + unsigned(tile21);
                            b_reg <= std_logic_vector(sum2(8 downto 1));
                        end if;
                    when GRBG =>
                        if left = '1' then
                            sum2 := resize(unsigned(tile01), 9) + unsigned(tile21);
                            r_reg <= std_logic_vector(sum2(8 downto 1));
                            
                            g_reg <= tile11;
                            
                            sum2 := resize(unsigned(tile10), 9);
                            b_reg <= std_logic_vector(sum2(8 downto 1));  
                        else
                            sum2 := resize(unsigned(tile01), 9) + unsigned(tile21);
                            r_reg <= std_logic_vector(sum2(8 downto 1));
                            
                            g_reg <= tile11;
                            
                            sum2 := resize(unsigned(tile10), 9) + unsigned(tile12);
                            b_reg <= std_logic_vector(sum2(8 downto 1));                        
                        end if;
                    
                        
                    
                    when BGGR =>
                        if down_left = '1' then
                            r_reg <= tile11;
                        
                            sum4 := resize(unsigned(tile21), 10) + unsigned(tile10);
                            g_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            sum4 := resize(unsigned(tile20), 10);
                            b_reg <= std_logic_vector(sum4(9 downto 2));
                        elsif left = '1' then
                            r_reg <= tile11;
                        
                            sum4 := resize(unsigned(tile01), 10) + unsigned(tile21) + unsigned(tile10);
                            g_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            sum4 := resize(unsigned(tile00), 10) + unsigned(tile20);
                            b_reg <= std_logic_vector(sum4(9 downto 2));
                        elsif down = '1' then
                            r_reg <= tile11;
                        
                            sum4 := resize(unsigned(tile21), 10) + unsigned(tile10) + unsigned(tile12);
                            g_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            sum4 := resize(unsigned(tile20), 10) + unsigned(tile22);
                            b_reg <= std_logic_vector(sum4(9 downto 2));
                        else
                            r_reg <= tile11;
                        
                            sum4 := resize(unsigned(tile01), 10) + unsigned(tile21) + 
                                    unsigned(tile10) + unsigned(tile12);
                            g_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            sum4 := resize(unsigned(tile00), 10) + unsigned(tile02) + 
                                    unsigned(tile20) + unsigned(tile22);
                            b_reg <= std_logic_vector(sum4(9 downto 2));
                        end if;
                    
                    when RGGB =>
                        if up_right = '1' then
                            sum4 := resize(unsigned(tile02), 10);
                            r_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            sum4 := resize(unsigned(tile01), 10) + unsigned(tile12);
                            g_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            b_reg <= tile11;
                        elsif right = '1' then
                            sum4 := resize(unsigned(tile02), 10) + unsigned(tile22);
                            r_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            sum4 := resize(unsigned(tile01), 10) + unsigned(tile21) + unsigned(tile12);
                            g_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            b_reg <= tile11;
                        else
                            sum4 := resize(unsigned(tile00), 10) + unsigned(tile02) + 
                                    unsigned(tile20) + unsigned(tile22);
                            r_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            sum4 := resize(unsigned(tile01), 10) + unsigned(tile21) + 
                                    unsigned(tile10) + unsigned(tile12);
                            g_reg <= std_logic_vector(sum4(9 downto 2));
                            
                            b_reg <= tile11;
                        end if;
                    
                    when others =>
                        r_reg <= (others => '0');
                        g_reg <= (others => '0');
                        b_reg <= (others => '0');
                end case;
            else 
                valid_out <= '0';
            end if;
        end if;        
    end process;
    
    r <= r_reg;
    g <= g_reg;
    b <= b_reg;
end color_filer_arch;

