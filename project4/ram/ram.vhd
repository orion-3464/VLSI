library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ram is
	generic ( data_width : integer := 8 );                          -- width of data (bits)
	
    port (  clk  : in std_logic;
            we   : in std_logic;                                    -- memory write enable
            en   : in std_logic;				                    -- operation enable
            addr : in std_logic_vector(2 downto 0);                 -- memory address
            di   : in std_logic_vector(data_width-1 downto 0);		-- input data
            do   : out std_logic_vector(data_width-1 downto 0));    -- output data
end ram;

architecture ram_arch of ram is
    type ram_type is array (7 downto 0) of std_logic_vector (data_width-1 downto 0);
    signal RAM : ram_type := (others => (others => '0'));
    
begin
    process (clk)
    variable input: std_logic_vector(7 downto 0);
    begin
        if rising_edge(clk) then
            if en = '1' then
                if we = '1' then				            -- write operation
                    for i in 0 to 6 loop
                        RAM(i) <= RAM(i+1);
                    end loop;
                    RAM(7) <= di;
                    do <= di;
                else 
                    do <= RAM(to_integer(unsigned(addr)));
                end if;
            end if;
        end if;
    end process;   
end ram_arch;

