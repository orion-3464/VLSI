library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Debayering_Filter is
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
--        fifo_col_count: out unsigned(N-1 downto 0);
--        fifo_row_count: out unsigned(N-1 downto 0);
--        calc_col_count: out unsigned(N-1 downto 0);
--        calc_row_count: out unsigned(N-1 downto 0);
        
--        deb_wr_en                                   : out std_logic; 
--        deb_tile00, deb_tile01, deb_tile02          : out std_logic_vector(7 downto 0);
--        deb_tile10, deb_tile11, deb_tile12          : out std_logic_vector(7 downto 0);
--        deb_tile20, deb_tile21, deb_tile22          : out std_logic_vector(7 downto 0);
--        deb_state                                   : out std_logic_vector(1 downto 0)
        );
end Debayering_Filter;

architecture Debayering_Filter_arch of Debayering_Filter is

    component ctrl_unit is
        generic ( img_dim : integer := 32 );
        port(
            clk, rst        : in std_logic;
            new_image       : in std_logic;
            valid_in        : in std_logic;
            pixel_in        : in std_logic_vector(7 downto 0); 
        
            pixel_out                       : out std_logic_vector(7 downto 0);
            color_rst                       : out std_logic;
            ser2par_rst                     : out std_logic; 
            wr_en                           : out std_logic;
            color_en                        : out std_logic;
            color_state                     : out std_logic_vector(1 downto 0);
            image_finished                  : out std_logic;
            up_right, down_left, down_right : out std_logic;
            left, right, down               : out std_logic
            
            -- DEBUG SIGNALS 
--            fifo_col_count: out unsigned(img_dim-1 downto 0);
--            fifo_row_count: out unsigned(img_dim-1 downto 0);
--            calc_col_count: out unsigned(img_dim-1 downto 0);
--            calc_row_count: out unsigned(img_dim-1 downto 0)
        );
    end component;
    
    

    component ser2par is
        generic ( depth : integer := 32 );
        port(
            clk, rst          : in std_logic;
            wr_en             : in std_logic;
            pixel             : in std_logic_vector(7 downto 0);
            tile00            : out std_logic_vector(7 downto 0);
            tile01            : out std_logic_vector(7 downto 0);
            tile02            : out std_logic_vector(7 downto 0);
            tile10            : out std_logic_vector(7 downto 0);
            tile11            : out std_logic_vector(7 downto 0);
            tile12            : out std_logic_vector(7 downto 0);
            tile20            : out std_logic_vector(7 downto 0);
            tile21            : out std_logic_vector(7 downto 0);
            tile22            : out std_logic_vector(7 downto 0));
    end component;
    
    component color_filler is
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
    end component;

-- signals 
    signal color_rst        : std_logic;
    signal ser2par_rst      : std_logic; 
    signal wr_en            : std_logic;
    signal color_en         : std_logic;
    signal color_state      : std_logic_vector(1 downto 0);
    signal tile00           : std_logic_vector(7 downto 0);
    signal tile01           : std_logic_vector(7 downto 0);
    signal tile02           : std_logic_vector(7 downto 0);
    signal tile10           : std_logic_vector(7 downto 0);
    signal tile11           : std_logic_vector(7 downto 0);
    signal tile12           : std_logic_vector(7 downto 0);
    signal tile20           : std_logic_vector(7 downto 0);
    signal tile21           : std_logic_vector(7 downto 0);
    signal tile22           : std_logic_vector(7 downto 0);
    
    signal pixel_out_ctrl   : std_logic_vector(7 downto 0);
    
    signal up_right, down_left, down_right : std_logic := '0';
    signal left, right, down               : std_logic := '0';
    
--    signal image_finished_ctrl : std_logic := '0';
    
begin
--    change the signal image_finished_ctrl to image_finished
    ctrl_unit_deb : ctrl_unit 
        generic map (img_dim => N)
        port map (clk, rst_n, new_image, valid_in, pixel, pixel_out_ctrl, color_rst, ser2par_rst, wr_en, color_en, color_state, 
        image_finished, up_right, down_left, down_right, left, right, down);
--        fifo_col_count, fifo_row_count, calc_col_count, calc_row_count);
                  
    ser2par_deb : ser2par
        generic map (depth => N)
        port map (clk, ser2par_rst, wr_en, pixel_out_ctrl, 
                  tile00, tile01, tile02, tile10, tile11, tile12, tile20, tile21, tile22);
                  
    color_filler_deb : color_filler
        port map (clk, color_rst, color_en, color_state,
                  tile00, tile01, tile02, tile10, tile11, tile12, tile20, tile21, tile22,
                  up_right, down_left, down_right, left, right, down,
                  valid_out, r, g, b);
                  
--    sync_process: process(clk, rst_n)
--    begin
--        if rst_n = '0' then
--            image_finished <= '0';
--        elsif rising_edge(clk) then
--            if image_finished_ctrl = '1' then
--                image_finished <= '1';
--            elsif new_image = '1' then
--                image_finished <= '0';
--            end if;
--        end if;
--    end process;
    
--    deb_wr_en <= wr_en;
--    deb_state <= color_state;
--    deb_tile00 <= tile00;
--    deb_tile01 <= tile01;
--    deb_tile02 <= tile02;
--    deb_tile10 <= tile10;
--    deb_tile11 <= tile11;
--    deb_tile12 <= tile12;
--    deb_tile20 <= tile20;
--    deb_tile21 <= tile21;
--    deb_tile22 <= tile22;
    
end Debayering_Filter_arch;
