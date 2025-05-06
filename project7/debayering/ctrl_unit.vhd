library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ctrl_unit is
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
        
--         DEBUG SIGNALS
--        fifo_col_count: out unsigned(img_dim-1 downto 0);
--        fifo_row_count: out unsigned(img_dim-1 downto 0);
--        calc_col_count: out unsigned(img_dim-1 downto 0);
--        calc_row_count: out unsigned(img_dim-1 downto 0)
        );
end ctrl_unit;

architecture ctrl_unit_arch of ctrl_unit is
    type state_type is (VALID_IN_FIFO, VALID_IN_CALC, REST, RESET);
    signal PS, NS : state_type;
    
    constant size : integer := img_dim * img_dim;

-- signals
    signal col_fifo_count   : unsigned(11 downto 0) := (others => '0');
    signal row_fifo_count   : unsigned(11 downto 0) := (others => '0');
    signal col_count        : unsigned(11 downto 0) := (others => '0');
    signal row_count        : unsigned(11 downto 0) := (others => '0');
    
begin
    sync_proc: process(clk, rst) -- removed NS from processs sensitivity list
    begin
        if rst = '0' then
            PS <= RESET;
        elsif rising_edge(clk) then
            PS <= NS;
        end if;
    end process;
    
    comb_proc: process(PS, clk)
    begin
        if rising_edge(clk) then
            wr_en <= '0';
            image_finished <= '0';
            color_en <= '0';
            ser2par_rst <= '1';
            color_rst <= '1';
            color_state <= "00";
            up_right <= '0';
            down_left <= '0';
            down_right <= '0';
            right <= '0';
            left <= '0';
            down <= '0';
            
            case PS is 
                when VALID_IN_FIFO =>
                    if valid_in = '1' then -- WE SUPPOSE VALID_IN UP SYNC
                        wr_en <= '1';
                        pixel_out <= pixel_in;
                        
                        if row_fifo_count = 2 and col_fifo_count = 0 then -- TESTBENCH DEBUG (col 1 or 2)
                            NS <= VALID_IN_CALC;
                        elsif col_fifo_count = img_dim - 1 then
                            row_fifo_count <= row_fifo_count + 1;
                            col_fifo_count <= (others => '0');
                        else 
                            col_fifo_count <= col_fifo_count + 1; 
                        end if;
                                      
                    elsif valid_in = '0' then
                        wr_en <= '0';
                    end if;
                       
                when VALID_IN_CALC =>
                    if valid_in = '1' then
                        wr_en <= '1';
                        pixel_out <= pixel_in;
                        color_en <= '1';
                    
                        -- Define calculation state
                        if col_count(0) = '1' and row_count(0) = '1' then
                            color_state <= "00"; --"00"
                        elsif col_count(0) = '0' and row_count(0) = '0' then
                            color_state <= "01"; --"01"
                        elsif col_count(0) = '0' and row_count(0) = '1' then
                            color_state <= "10"; --"10"
                        elsif col_count(0) = '1' and row_count(0) = '0' then
                            color_state <= "11"; --"11"
                        else
                            color_state <= "00";        
                        end if;
                        
                        -- Corner cases
                        if col_count = 0 and (row_count > 0 and row_count < img_dim-1) then
                            left <= '1';
                        elsif col_count = img_dim-1 and (row_count > 0 and row_count < img_dim-1) then
                            right <= '1';
                        elsif col_count = img_dim-1 and row_count = 0 then 
                            up_right <= '1';
                        end if;
                        
                        -- Did we receive all pixels?
                        if row_count = img_dim - 3 and col_count = img_dim -3 then -- CHECK ROW_COUNT (-2 -3)
                            NS <= REST;
                            col_count <= col_count + 1;
                        -- Change row
                        elsif col_count = img_dim - 1 then
                            col_count <= (others => '0');
                            row_count <= row_count + 1;
                        else 
                            col_count <= col_count + 1;
                        end if;                 
                        
                    elsif valid_in = '0' then
                        wr_en <= '0';
                        
                        if row_count = img_dim - 3 and col_count = img_dim - 2 then
                            wr_en <= '1';
                            pixel_out <= (others => '0');
                            color_en <= '1';
                            
                            -- Define calculation state
                            if col_count(0) = '1' and row_count(0) = '1' then
                                color_state <= "00"; --"00"
                            elsif col_count(0) = '0' and row_count(0) = '0' then
                                color_state <= "01"; --"01"
                            elsif col_count(0) = '0' and row_count(0) = '1' then
                                color_state <= "10"; --"10"
                            elsif col_count(0) = '1' and row_count(0) = '0' then
                                color_state <= "11"; --"11"
                            else
                                color_state <= "00";        
                            end if;
                            
                            col_count <= col_count + 1;
                        end if;
                    end if;
                
                
                
                when REST =>
                    wr_en <= '1';
                    pixel_out <= (others => '0');
                    color_en <= '1';
                    
                    -- Define calculation state
                    if col_count(0) = '1' and row_count(0) = '1' then
                        color_state <= "00";
                    elsif col_count(0) = '0' and row_count(0) = '0' then
                        color_state <= "01";
                    elsif col_count(0) = '0' and row_count(0) = '1' then
                        color_state <= "10";
                    elsif col_count(0) = '1' and row_count(0) = '0' then
                        color_state <= "11";        
                    end if;
                    
                    -- Corner cases
                    if row_count = img_dim-1 and (col_count > 0 and col_count < img_dim-1) then
                        down <= '1';
                    elsif row_count = img_dim-1 and col_count = 0 then
                        down_left <= '1';
                    elsif row_count = img_dim-1 and col_count = img_dim-1 then
                        down_right <= '1';
                    elsif col_count = 0 and (row_count > 0 and row_count < img_dim-1) then
                        left <= '1';
                    elsif col_count = img_dim-1 and (row_count > 0 and row_count < img_dim-1) then
                        right <= '1';
                    end if;
                 
                    -- Finished?
                    if row_count = img_dim and col_count = 0 then
                        image_finished <= '1';
                        NS <= RESET;
                    end if;
                    
                    if row_count = img_dim and col_count = 1 then
                        wr_en <= '0';
                        col_count <= (others => '0');
                        row_count <= (others => '0');
                        col_fifo_count <= (others => '0');
                        row_fifo_count <= (others => '0');
                        color_rst <= '0';
                        ser2par_rst <= '0';
                    -- Change row
                    elsif col_count = img_dim - 1 then
                        col_count <= (others => '0');
                        row_count <= row_count + 1;
                    else 
                        col_count <= col_count + 1;
                    end if;
     
                when RESET =>
                    color_rst <= '0';
                    ser2par_rst <= '0';
                    wr_en <= '0';
                    image_finished <= '0';
                    col_fifo_count <= (others => '0');
                    row_fifo_count <= (others => '0');
                    col_count <= (others => '0');
                    row_count <= (others => '0');
                    pixel_out <= (others => '0');
                    up_right <= '0';
                    down_left <= '0';
                    down_right <= '0';
                    right <= '0';
                    left <= '0';
                    down <= '0';
                    NS <= VALID_IN_FIFO;  
            end case;
        end if;
    end process;
    
--    fifo_col_count <= col_fifo_count;
--    fifo_row_count <= row_fifo_count;
--    calc_col_count <= col_count;
--    calc_row_count <= row_count;
    
end ctrl_unit_arch;
