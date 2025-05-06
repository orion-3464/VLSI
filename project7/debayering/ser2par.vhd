library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ser2par is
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
end ser2par;

architecture ser2par of ser2par is
-- components   
    component dff is
        port(
            clk, rst    : in std_logic;
            wr_en       : in std_logic; 
            D           : in std_logic_vector(7 downto 0);
            Q           : out std_logic_vector(7 downto 0)
        );
    end component;
    
    component fifo is
        generic ( N : integer := 32 );
        
        port (
            clk, rst        : in std_logic;
            wr_en           : in std_logic;
            pixel_in        : in std_logic_vector(7 downto 0);
            pixel_out       : out std_logic_vector(7 downto 0));
    end component;
    
-- signal
    signal fifo0_out    : std_logic_vector(7 downto 0) := (others => '0');
    signal fifo1_out    : std_logic_vector(7 downto 0) := (others => '0');
    signal fifo2_out    : std_logic_vector(7 downto 0) := (others => '0');
    signal a, b, c      : std_logic_vector(7 downto 0) := (others => '0');
    
    signal dff00_out, dff01_out, dff02_out     : std_logic_vector(7 downto 0) := (others => '0');
    signal dff10_out, dff11_out, dff12_out     : std_logic_vector(7 downto 0) := (others => '0');
    signal dff20_out, dff21_out, dff22_out     : std_logic_vector(7 downto 0) := (others => '0');
begin
    fifo0: fifo 
        generic map (N => depth) 
        port map(clk, rst, wr_en, pixel, fifo0_out);
        
    fifo1: fifo 
        generic map (N => depth) 
        port map(clk, rst, wr_en, fifo0_out, fifo1_out);
    
    fifo2: fifo 
        generic map (N => depth) 
        port map(clk, rst, wr_en, fifo1_out, fifo2_out);

    dff00: dff port map(clk, rst, wr_en, fifo0_out, dff00_out);
    dff01: dff port map(clk, rst, wr_en, dff00_out, dff01_out);
    dff02: dff port map(clk, rst, wr_en, dff01_out, dff02_out);
    
    dff10: dff port map(clk, rst, wr_en, fifo1_out, dff10_out);
    dff11: dff port map(clk, rst, wr_en, dff10_out, dff11_out);
    dff12: dff port map(clk, rst, wr_en, dff11_out, dff12_out);
    
    dff20: dff port map(clk, rst, wr_en, fifo2_out, dff20_out);
    dff21: dff port map(clk, rst, wr_en, dff20_out, dff21_out);
    dff22: dff port map(clk, rst, wr_en, dff21_out, dff22_out);
    
--    a <= fifo0_out;
--    b <= fifo1_out;
--    c <= fifo2_out;
    
    tile00 <= dff00_out;    
    tile01 <= dff01_out;           
    tile02 <= dff02_out;            
    tile10 <= dff10_out;            
    tile11 <= dff11_out;     
    tile12 <= dff12_out;
    tile20 <= dff20_out;          
    tile21 <= dff21_out;           
    tile22 <= dff22_out;         
end ser2par;
