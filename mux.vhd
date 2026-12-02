library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux is
    Port (A : in  STD_LOGIC_VECTOR (1 downto 0);
          B : in  STD_LOGIC_VECTOR (1 downto 0);
          f : out STD_LOGIC);
end mux;

architecture Behavioral of mux is

    signal S : STD_LOGIC_VECTOR (2 downto 0);   -- naslov A1 A0 B1

begin

    S <= A(1) & A(0) & B(1);

    f <= not B(0) when S = "010" else
         '1'      when S = "100" else
         '1'      when S = "110" else
         not B(0) when S = "111" else
         '0';                                   -- I0, I1, I3, I5 = 0

end Behavioral;
