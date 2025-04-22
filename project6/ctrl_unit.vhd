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
        wr_en, rd_en                    : out std_logic;
        color_en                        : out std_logic;
        color_state                     : out std_logic_vector(1 downto 0);
        image_finished                  : out std_logic;
        up_right, down_left, down_right : out std_logic;
        left, right, down               : out std_logic
        
        -- DEBUG SIGNALS
--        fifo_col_count: out unsigned(img_dim-1 downto 0);
--        fifo_row_count: out unsigned(img_dim-1 downto 0);
--        calc_col_count: out unsigned(img_dim-1 downto 0);
--        calc_row_count: out unsigned(img_dim-1 downto 0)
        
        );
end ctrl_unit;

architecture ctrl_unit_arch of ctrl_unit is
    type state_type is (STALL_WAIT_IMG, STALL_NEW_IMG_END, STALL_WAIT_VALID_IN, STALL_VALID_IN_END, 
                        WRITE_FIFO, READ_FIFO, WRITE_CALC, READ_CALC, REST_WRITE, REST_READ, TRANSISION, RESET);
    signal PS, NS : state_type;
    
    constant size : integer := img_dim * img_dim;

-- signals
    signal col_fifo_count   : unsigned(img_dim - 1 downto 0) := (others => '0');
    signal row_fifo_count   : unsigned(img_dim - 1 downto 0) := (others => '0');
    signal col_count        : unsigned(img_dim - 1 downto 0) := (others => '0');
    signal row_count        : unsigned(img_dim - 1 downto 0) := (others => '0');
    
begin
    sync_proc: process(clk, rst, NS)
    begin
        if rst = '0' then
            PS <= RESET;
        elsif rising_edge(clk) then
            PS <= NS;
        end if;
    end process;
    
    comb_proc: process(PS, new_image, valid_in)
    begin
        wr_en <= '0';
        rd_en <= '0';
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
            when STALL_WAIT_IMG =>
                if new_image = '1' then
                    NS <= STALL_NEW_IMG_END;
                end if;
                
            when STALL_NEW_IMG_END =>   -- DESIGN DECISION
                if new_image = '0' then
                    NS <= STALL_WAIT_VALID_IN;
                end if;
                
            when STALL_WAIT_VALID_IN =>
                if valid_in = '1' then
                    NS <= STALL_VALID_IN_END;
                end if;
                
            when STALL_VALID_IN_END =>
                if valid_in = '0' then
                    if row_fifo_count = 2 and col_fifo_count = 1 then -- TESTBENCH DEBUG (col 1 or 2)
                        NS <= WRITE_CALC;
                    else
                        NS <= WRITE_FIFO;
                    end if;                 
                end if;
                
            when WRITE_FIFO =>
                NS <= READ_FIFO;
                wr_en <= '1';
                pixel_out <= pixel_in;
                
            when READ_FIFO =>
                NS <= STALL_WAIT_VALID_IN;
                rd_en <= '1';
                
                if col_fifo_count = img_dim - 1 then
                    row_fifo_count <= row_fifo_count + 1;
                    col_fifo_count <= (others => '0');
                else 
                    col_fifo_count <= col_fifo_count + 1; 
                end if;   
                   
            when WRITE_CALC =>
                NS <= READ_CALC;
                wr_en <= '1';
                pixel_out <= pixel_in;
            
            when READ_CALC =>
                rd_en <= '1';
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
                if row_count = img_dim - 3 and col_count = img_dim - 2 then -- CHECK ROW_COUNT (-2 -3)
                    NS <= TRANSISION;
                -- Change row
                elsif col_count = img_dim - 1 then
                    col_count <= (others => '0');
                    row_count <= row_count + 1;
                    NS <= STALL_WAIT_VALID_IN;
                else 
                    col_count <= col_count + 1;
                    NS <= STALL_WAIT_VALID_IN;
                end if;
                
            when TRANSISION =>
--                col_count <= (others => '0');
--                row_count <= row_count + 1;
                col_count <= col_count + 1;
                NS <= REST_WRITE;
                
            when REST_WRITE => 
                NS <= REST_READ;
                wr_en <= '1';
                pixel_out <= (others => '0');
            
            when REST_READ =>
                rd_en <= '1';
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
                    col_count <= (others => '0');
                    row_count <= (others => '0');
                    col_fifo_count <= (others => '0');
                    row_fifo_count <= (others => '0');
                    color_rst <= '0';
                    ser2par_rst <= '0';
                    NS <= STALL_WAIT_IMG;
                -- Change row
                elsif col_count = img_dim - 1 then
                    col_count <= (others => '0');
                    row_count <= row_count + 1;
                    NS <= REST_WRITE;
                else 
                    col_count <= col_count + 1;
                    NS <= REST_WRITE;
                end if;
 
            when RESET =>
                color_rst <= '0';
                ser2par_rst <= '0';
                wr_en <= '0';
                rd_en <= '0';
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
                NS <= STALL_WAIT_IMG;  
        end case;
    end process;
    
--    fifo_col_count <= col_fifo_count;
--    fifo_row_count <= row_fifo_count;
--    calc_col_count <= col_count;
--    calc_row_count <= row_count;
end ctrl_unit_arch;
