library ieee;
use ieee.std_logic_1164.all;

entity bpEjercicio1bis is
end bpEjercicio1bis;

architecture Behavioral of bpEjercicio1bis is
    signal A, B, C, D : std_logic := '0';
    signal XUUT1, YUUT1, XUUT2, YUUT2 : std_logic := '0';
    signal error_x, error_y : boolean := false;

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

    -- Proceso para comprobar que las señales no discrepan
    process
    begin

        -- esperando a que cambien las señales A, B, C y D
        wait for 10 ns;

        -- Esperando a que se estabilicen las señales sin avanzar en el tiempo.
        -- He introducido 3 esperas de 0 ns por ensayo y error
        -- Con 1 y 2 todavía no eran estables
        -- Al principio introduje mas de 3, pero luego lo fui ajustando
        -- El número de esperas es debido a los ciclos delta que necesitan mis componentes.
        wait for 0 ns; 
        wait for 0 ns;
        wait for 0 ns; 

        error_x <= (XUUT1 /= XUUT2);
        error_y <= (YUUT1 /= YUUT2);

        assert (not error_x)
            report "Error: UUT1 and UUT2 outputs differ!" &
            std_logic'image(XUUT1) & " /= " & std_logic'image(XUUT2)
            severity error;
        assert (not error_y)
            report "Error: YUUT1 and YUUT2 outputs differ!" &
            std_logic'image(YUUT1) & " /= " & std_logic'image(YUUT2)
            severity error;

    end process;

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
    
