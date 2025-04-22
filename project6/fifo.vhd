library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity fifo is
    generic ( N : integer := 32 );
    
    port (
        clk, rst        : in std_logic;
        wr_en, rd_en    : in std_logic;
        pixel_in        : in std_logic_vector(7 downto 0);
        pixel_out       : out std_logic_vector(7 downto 0));
end fifo;

architecture fifo_arch of fifo is 
    type fifo_type is array (N-1 downto 0) of std_logic_vector (7 downto 0);
    signal FIFO                     : fifo_type := ( others => (others => '0') );
    
begin
    fifo_rst: process(clk, rst)
    begin
        if rst = '0' then 
            FIFO <= (others => (others => '0'));
            pixel_out <= (others => '0');
            
        elsif rising_edge(clk) then
            if wr_en = '1' then
                shifting: for index in 0 to N-2 loop
                    FIFO(index+1) <= FIFO(index);
                end loop; 
                FIFO(0) <= pixel_in;
                          
            elsif rd_en = '1'then
                pixel_out <= FIFO(N-1);
            end if;
        end if;
    end process;           
end fifo_arch;
