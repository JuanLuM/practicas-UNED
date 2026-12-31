library ieee;
use ieee.std_logic_1164.all;

architecture Behavioral of Ejercicio1 is
begin
    -- X = A'B'D' + A'BC' + A'BD + AB'D
    X <= (not A and not B and not D) or 
         (not A and B and not C) or 
         (not A and B and D) or 
         (A and not B and D);
    -- Y = A'BD' + AB'D + A'BD
    Y <= (not A and B and not D) or 
         (A and not B and D) or 
         (not A and B and D);
end Behavioral;
