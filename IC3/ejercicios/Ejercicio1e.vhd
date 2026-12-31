library ieee;
use ieee.std_logic_1164.all;

entity bpEjercicio1 is
end bpEjercicio1;

architecture Behavioral of bpEjercicio1 is

    signal A, B, C, D : std_logic := '0';
    signal XUUT1, YUUT1, XUUT2, YUUT2 : std_logic := '0';

    component Ejercicio1 is
        Port (  X, Y : out std_logic;
                A, B, C, D : in  std_logic);
    end component;

    for UUT1 : Ejercicio1 use entity work.Ejercicio1(Behavioral);
    for UUT2 : Ejercicio1 use entity work.Ejercicio1(Structural);

begin

    -- Combina todos los posibles valores de entrada en 160 ns
    A <= not A after 10 ns;
    B <= not B after 20 ns;
    C <= not C after 40 ns;
    D <= not D after 80 ns;  

    UUT1: Ejercicio1 port map (XUUT1, YUUT1, A, B, C, D);
    UUT2: Ejercicio1 port map (XUUT2, YUUT2, A, B, C, D);

    -- Proceso para mostrar un mensaje al final de la simulación
    process
    begin
        wait for 160 ns;
        report "Simulation completed successfully." severity note;
        wait;
    end process;
    
end Behavioral;
    
