library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ram_tb is 
-- PORT()
end ram_tb;

architecture ram_tb_arch of ram_tb is
    component ram is
	generic ( data_width : integer := 8 );                          -- width of data (bits)
	
    port (  clk  : in std_logic;
            we   : in std_logic;                                    -- memory write enable
            en   : in std_logic;				                    -- operation enable
            addr : in std_logic_vector(2 downto 0);                 -- memory address
            di   : in std_logic_vector(data_width-1 downto 0);		-- input data
            do   : out std_logic_vector(data_width-1 downto 0));    -- output data
    end component;

    signal clk, we, en  : std_logic;
    signal addr         : std_logic_vector(2 downto 0);
    signal di,do        : std_logic_vector(7 downto 0);
    
    constant clk_period : time := 20 ns;
begin

    uut: ram port map (clk, we, en, addr, di, do);
    
    clock: process
    begin
        clk <= '1';
        wait for clk_period / 2;
        
        clk <= '0';
        wait for clk_period / 2;
    end process;
    
    testing: process
    begin
        en <= '1';
        we <= '1';
        addr <= "111";
        di <= X"01";
        wait for clk_period;
        
        for i in 6 downto 0 loop
            we <= '0';
            addr <= std_logic_vector(TO_UNSIGNED(i, 3));
            di <= X"04";
            wait for clk_period;
        end loop;
        
        we <= '1';
        addr <= "111";
        di <= X"02";
        wait for clk_period;
        
        for i in 6 downto 0 loop
            we <= '0';
            addr <= std_logic_vector(TO_UNSIGNED(i, 3));
            di <= X"05";
            wait for clk_period;
        end loop;
        
        we <= '1';
        addr <= "111";
        di <= X"03";
        wait for clk_period;
        
        for i in 6 downto 0 loop
            we <= '0';
            addr <= std_logic_vector(TO_UNSIGNED(i, 3));
            di <= X"06";
            wait for clk_period;
        end loop;
        
        we <= '1';
        addr <= "111";
        di <= X"04";
        wait for clk_period;
        
        for i in 6 downto 0 loop
            we <= '0';
            addr <= std_logic_vector(TO_UNSIGNED(i, 3));
            di <= X"07";
            wait for clk_period;
        end loop;
    end process;
    
        
--    addr_count: process
--    begin 
--        for counter in 7 downto 0 loop
--            addr <= std_logic_vector(to_unsigned(counter,3));
--            wait for clk_period;
--        end loop;
--    end process;
        
--    testing: process
--    begin
--        en <= '1';
--        we <= '1';
--        di <= X"01";
--        wait for clk_period;
        
--        for i in 0 to 6 loop
--            we <= '0';
--            di <= X"02";
--            wait for clk_period;
--        end loop;
        
--        en <= '1';
--        we <= '1';
--        di <= X"02";
--        wait for clk_period;
        
--        for i in 0 to 6 loop
--            we <= '0';
--            di <= X"03";
--            wait for clk_period;
--        end loop;
        
--        en <= '1';
--        we <= '1';
--        di <= X"03";
--        wait for clk_period;
        
--        for i in 0 to 6 loop
--            we <= '0';
--            di <= X"04";
--            wait for clk_period;
--        end loop;
--    end process;

end ram_tb_arch;
