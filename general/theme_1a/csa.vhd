library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity csa is
    generic ( N : integer := 12 );

    port (
        A0, A1, A2 : in std_logic_vector(N-1 downto 0);
        s, c       : out std_logic_vector(N downto 0));
end csa;

architecture csa_arch of csa is

component full_adder is
    port ( a, b, cin : in std_logic;
           s, cout : out std_logic);
end component;

begin
    gen_adders: for i in 0 to N-1 generate
        FA_inst: full_adder
            port map (
                a    => A1(i),
                b    => A2(i),
                cin  => A0(i),
                s    => s(i),
                cout => c(i+1)
            );
    end generate;
    
    c(0) <= '0';
    s(N) <= '0';

end csa_arch;

