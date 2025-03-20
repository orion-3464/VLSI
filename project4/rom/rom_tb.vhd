library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity rom_tb is
--  Port ( );
end rom_tb;

architecture rom_tb_arch of rom_tb is
    component rom is
        generic ( coeff_width : integer := 8 );  				            -- width of coefficients (bits)
        
        Port (  clk : in  std_logic;
                en : in  std_logic;				                            -- operation enable
                addr : in  std_logic_vector(2 downto 0);			        -- memory address
                rom_out : out  std_logic_vector(coeff_width-1 downto 0));   -- output data
    end component;
    
    signal clk, en : std_logic := '0';
    signal addr    : std_logic_vector(2 downto 0) := "000";
    signal rom_out : std_logic_vector(7 downto 0) ;
    
    constant CLK_PERIOD : time := 20 ns;  
begin
    uut: rom port map ( clk, en, addr, rom_out );

    clk_process: process
    begin
        clk <= '1';
        wait for CLK_PERIOD / 2;
        clk <= '0';
        wait for CLK_PERIOD / 2;
    end process;

    testing: process
    begin
        en <= '1'; 
               
        for i in 0 to 7 loop
            addr <= std_logic_vector(to_unsigned(i, 3));  
            wait for CLK_PERIOD;  
        end loop;

        std.env.stop;
    end process;

end rom_tb_arch;
