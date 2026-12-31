library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

architecture Structural of Ejercicio1 is
    signal An, Bn, Cn, Dn : STD_LOGIC;
    signal sA1, sA2, sA3, sA4, sA5, sA6 : STD_LOGIC;
begin

    -- Inversores
    IA: entity work.inversor(invBehavioral) port map (An, A);
    IB: entity work.inversor(invBehavioral) port map (Bn, B);
    IC: entity work.inversor(invBehavioral) port map (Cn, C);
    ID: entity work.inversor(invBehavioral) port map (Dn, D);

    -- Puertas AND
    A1: entity work.and3(and3Behavioral) port map (sA1, An, Bn, Dn);
    A2: entity work.and3(and3Behavioral) port map (sA2, An, B, Cn);
    A3: entity work.and3(and3Behavioral) port map (sA3, An, B, D);
    A4: entity work.and3(and3Behavioral) port map (sA4, A, Bn, D);
    A5: entity work.and2(and2Behavioral) port map (sA5, An, B);

    -- Puertas OR
    O1: entity work.or4(or4Behavioral) port map (X, sA1, sA2, sA3, sA4);
    O2: entity work.or2(or2Behavioral) port map (Y, sA4, sA5);

end Structural;
