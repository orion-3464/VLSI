library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;


entity Debayering_textio_tb is
--  Port ( );
end Debayering_textio_tb;

architecture Debayering_textio_tb_arch of Debayering_textio_tb is
    component Debayering_Filter is
        generic(
            N   : integer := 32     -- image NxN
        );
        port(
            clk             : in std_logic;
            rst_n           : in std_logic;
            new_image       : in std_logic;
            valid_in        : in std_logic;
            pixel           : in std_logic_vector(7 downto 0);
            image_finished  : out std_logic;
            valid_out       : out std_logic;
            r,g,b           : out std_logic_vector(7 downto 0)
            
            -- DEBUG SIGNALS 
--            fifo_col_count: out unsigned(N-1 downto 0);
--            fifo_row_count: out unsigned(N-1 downto 0);
--            calc_col_count: out unsigned(N-1 downto 0);
--            calc_row_count: out unsigned(N-1 downto 0);
            
--            deb_wr_en, deb_rd_en                        : out std_logic;
--            deb_tile00, deb_tile01, deb_tile02          : out std_logic_vector(7 downto 0);
--            deb_tile10, deb_tile11, deb_tile12          : out std_logic_vector(7 downto 0);
--            deb_tile20, deb_tile21, deb_tile22          : out std_logic_vector(7 downto 0);
--            deb_state                                   : out std_logic_vector(1 downto 0)
            );
    end component;
    
-- signals 
    signal clk             : std_logic := '0';
    signal rst_n           : std_logic := '0';
    signal new_image       : std_logic := '0';
    signal valid_in        : std_logic := '0';
    signal pixel           : std_logic_vector(7 downto 0) := (others => '0');
    signal image_finished  : std_logic;
    signal valid_out       : std_logic;
    signal r,g,b           : std_logic_vector(7 downto 0);
    
    constant clk_period    : time := 20 ns;
    
    -- DEBUG SIGNALS 
--    signal fifo_col_count  : unsigned(32 - 1 downto 0);
--    signal fifo_row_count  : unsigned(32 - 1 downto 0);
--    signal calc_col_count  : unsigned(32 - 1 downto 0);
--    signal calc_row_count  : unsigned(32 - 1 downto 0);
    
--    signal deb_wr_en, deb_rd_en                        : std_logic;
--    signal deb_tile00, deb_tile01, deb_tile02          : std_logic_vector(7 downto 0);
--    signal deb_tile10, deb_tile11, deb_tile12          : std_logic_vector(7 downto 0);
--    signal deb_tile20, deb_tile21, deb_tile22          : std_logic_vector(7 downto 0);
--    signal deb_state                                   : std_logic_vector(1 downto 0);
begin
    uut: Debayering_Filter 
        port map (clk, rst_n, new_image, valid_in, pixel, image_finished, valid_out, r, g, b);
                  
    clock: process
    begin
        clk <= '1';
        wait for clk_period / 2;
        
        clk <= '0';
        wait for clk_period / 2;
    end process;
    
    testing: process
        constant NUM_COL                : integer := 1;   -- number of column of file
        
        type t_integer_array is array (integer range <> ) of integer;
        file test_vector                : text open read_mode is "/home/dimitris/Documents/Dvlsi/inputs.txt";
        variable row                    : line;
        variable v_data_read            : t_integer_array(1 to NUM_COL);
        variable v_data_row_counter     : integer := 0;
    begin 
        rst_n <= '0';
        v_data_row_counter     := 0;
        v_data_read            := (others=> -1);
        wait for clk_period;
        
        rst_n <= '1';
        wait for clk_period;
        wait for clk_period;
        wait for clk_period;
        
        -- NEW IMAGE 
        new_image <= '1';
        for index in 1 to 5 loop
            wait for clk_period;
        end loop;
        
        new_image <= '0';
        for index in 1 to 5 loop
            wait for clk_period;
        end loop;
        
        -- READING INPUTS
        for index in 0 to 1023 loop
          -- read from input file in "row" variable
          if(not endfile(test_vector)) then
            v_data_row_counter := v_data_row_counter + 1;
            readline(test_vector,row);
          end if;
        
          -- read integer number from "row" variable in integer array
          for kk in 1 to NUM_COL loop
            read(row,v_data_read(kk));
          end loop;
          
            valid_in <= '1';
            pixel <= std_logic_vector(to_unsigned(v_data_read(1), 8));
            for index in 1 to 5 loop
                wait for clk_period;
            end loop;
            valid_in <= '0';
            for index in 1 to 5 loop
                wait for clk_period;
            end loop;
        end loop;
        
        for i in 0 to 200 loop
            wait for clk_period;
        end loop; 
            
        std.env.stop;
    end process;


end Debayering_textio_tb_arch;
