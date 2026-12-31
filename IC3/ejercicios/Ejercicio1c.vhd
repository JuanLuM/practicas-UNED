library ieee;
use ieee.std_logic_1164.all;
-- INVERSOR
entity inversor is
    Port (  xn : out std_logic;
            x : in  std_logic);
end inversor; 
architecture invBehavioral of inversor is
begin
    xn <= not x;
end invBehavioral;

library ieee;
use ieee.std_logic_1164.all;
-- PUERTA AND DE 3 ENTRADAS
entity and3 is
    Port (  sA : out std_logic;
            x, y, z : in  std_logic);
end and3;
architecture and3Behavioral of and3 is
begin
    sA <= x and y and z;
end and3Behavioral;

library ieee;
use ieee.std_logic_1164.all;
-- PUERTA AND DE 2 ENTRADAS
entity and2 is
    Port (  sA : out std_logic;
            x, y : in  std_logic);
end and2;
architecture and2Behavioral of and2 is
begin
    sA <= x and y;
end and2Behavioral;

library ieee;
use ieee.std_logic_1164.all;
-- PUERTA OR DE 4 ENTRADAS
entity or4 is
    Port (  sO : out std_logic;
            x, y, z, w : in  std_logic);
end or4;
architecture or4Behavioral of or4 is
begin
    sO <= x or y or z or w;
end or4Behavioral;

library ieee;
use ieee.std_logic_1164.all;
-- PUERTA OR DE 2 ENTRADAS
entity or2 is
    Port (  sO : out std_logic;
            x, y : in  std_logic);
end or2;
architecture or2Behavioral of or2 is
begin
    sO <= x or y;
end or2Behavioral;  
