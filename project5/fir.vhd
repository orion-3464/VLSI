library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity fir is
    port (
        clk, rst, valid_in : in std_logic;
        x                  : in std_logic_vector(7 downto 0);
        valid_out          : out std_logic;
        y                  : out std_logic_vector(18 downto 0));
end fir;

architecture fir_arch of fir is
    component ctrl_unit is
    port (
        clk, rst, valid_in          : in std_logic;
        rom_address, ram_address    : out std_logic_vector(2 downto 0);
        we, en                      : out std_logic;
        mac_init, valid_out         : out std_logic);
    end component;
    
    component ram is
        generic ( data_width : integer := 8 );                         
        
        port (  clk  : in std_logic;
                we   : in std_logic;                                    
                en   : in std_logic;                    
                addr : in std_logic_vector(2 downto 0);                 
                di   : in std_logic_vector(data_width-1 downto 0);
                do   : out std_logic_vector(data_width-1 downto 0));    
    end component;
    
    component rom is
        generic ( coeff_width : integer := 8 );              
        
        Port (  clk : in  std_logic;
                en : in  std_logic;                            
                addr : in  std_logic_vector(2 downto 0);        
                rom_out : out  std_logic_vector(coeff_width-1 downto 0));   
    end component;
    
    component mac is
        port (
            mac_en         :   in std_logic;
            mac_init       :   in std_logic;
            clk            :   in std_logic;
            rst            :   in std_logic;
            h, x           :   in std_logic_vector(7 downto 0);
            mac_out        :   out std_logic_vector(18 downto 0));
    end component;
    
    signal count                            : unsigned(2 downto 0) := "000";
    signal rom_addr_reg, ram_addr_reg       : std_logic_vector(2 downto 0) := "000";
    signal ram_out, rom_out                 : std_logic_vector(7 downto 0) := (others => '0');
    signal mac_init_reg1, mac_init_reg2     : std_logic := '1';
    signal en_reg, we_reg                   : std_logic := '0';
    
    signal y_mac                            : std_logic_vector(18 downto 0) := (others => '0');
    signal valid_out_new                    : std_logic := '0';
    
    signal y_reg : std_logic_vector(18 downto 0) := (others => '0');
signal valid_out_reg : std_logic := '0';
begin
    ctrl: ctrl_unit  port map ( clk, rst, valid_in, rom_addr_reg, ram_addr_reg, we_reg, en_reg, mac_init_reg1, valid_out_new );
    ram_mem: ram port map ( clk, we_reg, en_reg, ram_addr_reg, x, ram_out );
    rom_mem: rom port map ( clk, en_reg, rom_addr_reg, rom_out );
    m: mac port map ( en_reg, mac_init_reg2, clk, rst, rom_out, ram_out, y_mac );
    
    fir: process(clk)
    begin
        if rising_edge(clk) then
            mac_init_reg2 <= mac_init_reg1;
        end if;
    end process;
    
--    output: process(clk)
--        begin
--        if rising_edge(clk) then
--            if valid_out_new = '1' then
--                y_reg <= y_mac;
--                valid_out_reg <= '1';
--            elsif valid_in = '1' then
--                valid_out_reg <= '0';
--            end if;
--        end if;
--    end process;
    
--    y <= y_reg;
--    valid_out <= valid_out_reg;


    output: process(clk)
        begin
        if rising_edge(clk) then
            if valid_out_new = '1' then
                y_reg <= y_mac;
                valid_out_reg <= '1';
            elsif valid_in = '1' then
                valid_out_reg <= '0';
            end if;
... (18 lines left)

