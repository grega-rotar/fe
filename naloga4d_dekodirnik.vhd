library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dekodirnik is
    Port (A      : in  STD_LOGIC_VECTOR (1 downto 0);
          Enable : in  STD_LOGIC;
          Y      : out STD_LOGIC_VECTOR (3 downto 0));
end dekodirnik;

architecture Behavioral of dekodirnik is

    signal S : STD_LOGIC_VECTOR (2 downto 0);

begin

    S <= Enable & A;                -- S = E A1 A0

    with S select
        Y <= "1110" when "000",     -- f0 = 0
             "1101" when "001",     -- f1 = 0
             "1011" when "010",     -- f2 = 0
             "0111" when "011",     -- f3 = 0
             "1111" when others;    -- E = 1

end Behavioral;
