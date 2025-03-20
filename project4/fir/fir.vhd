library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity fir is
    port (
        clk, rst, valid_in : in std_logic;
        x                  : in std_logic_vector(7 downto 0);
        valid_out          : out std_logic;
        y                  : out std_logic_vector(19 downto 0));
end fir;

architecture fir_arch of fir is
    component ctrl_unit is
        port (
            clk, rst, valid_in          : in std_logic;
            rom_address, ram_address    : out std_logic_vector(2 downto 0);
            mac_init, we, en            : out std_logic);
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
        generic ( coeff_width : integer :=8 );  				            
        
        Port (  clk : in  std_logic;
                en : in  std_logic;				                            
                addr : in  std_logic_vector(2 downto 0);			        
                rom_out : out  std_logic_vector(coeff_width-1 downto 0));   
    end component;
    
    component mac is
        port (
            mac_init       :   in std_logic;
            clk            :   in std_logic;
            rst            :   in std_logic;
            h, x           :   in std_logic_vector(7 downto 0);
            mac_out        :   out std_logic_vector(19 downto 0));
    end component;
    
        signal rom_addr, ram_addr           : std_logic_vector(2 downto 0);
        signal ram_out, rom_out             : std_logic_vector(7 downto 0);
        signal we, en, mac_init             : std_logic;
    
    signal count : unsigned(2 downto 0) := "000";    
begin
    ctrl: ctrl_unit  port map ( clk, rst, valid_in, rom_addr, ram_addr, mac_init, we, en );
    ram_mem: ram port map ( clk, we, en, ram_addr, x, ram_out );
    rom_mem: rom port map ( clk, en, rom_addr, rom_out );
    m: mac port map (mac_init, clk, rst, rom_out, ram_out, y);
        
    fir: process (clk)
    begin
        if rising_edge(clk) then
            if count = 7 then 
                valid_out <= '1';
                count <= "000";     
            else 
                valid_out <= '0';
                count <= count + 1;
            end if;
        end if;
    end process;
end fir_arch;

