library ieee;
use ieee.std_logic_1164.all;

entity bp_conversor is
end bp_conversor;

architecture bp_conversor of bp_conversor is

    -- Señales utilizadas para pasar valores a la entrada
    -- y comprobar la salida
    signal clk : std_logic := '0';
    signal reset : std_logic := '1';
    signal entrada : std_logic := '0';
    signal salida : std_logic_vector(7 downto 0) := (others => '0');
    signal valido : std_logic;
    signal empieza : std_logic := '0';
    
begin
    -- Iniciando los drivers de las señales de entrada
    reset <= '0' after 15 ns;
    empieza <= '1' after 40 ns, '0' after 60 ns;
    entrada <= '1' after 80 ns; 
    process -- señal de reloj
    begin
        wait for 10 ns;
        clk <= not clk;
    end process;

    uut: entity work.conversor(convBehavioural) 
                            port map (
                                DataOut => salida,
                                Valid => valido,
                                Clk => clk,
                                Reset => reset,
                                Start => empieza,
                                DataIn => entrada );

    -- Proceso para comprobar la salida.
    process
    begin
        -- Start = 0 en 60 ns
        -- 7 ciclos de reloj * 20 ns cada ciclo = 140 ns
        -- 140 ns + 60 ns = 200 ns
        -- 200 ns para que el valor sea el correcto.
        wait for 200 ns;
        assert (salida = "11111100") report "Error: wrong output (DataOut)"
            severity error;
        assert (valido = '1') report "Error: wrong output (Valid)"
            severity error;
        wait;
    end process;

end architecture bp_conversor;
