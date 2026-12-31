library ieee;
use ieee.std_logic_1164.all;

entity bp_conversor3 is
end bp_conversor3;

architecture bp_conversor of bp_conversor3 is

    -- Señales utilizadas para pasar valores a la entrada
    -- y comprobar la salida
    signal clk : std_logic := '0';
    signal reset : std_logic := '1';
    signal entrada : std_logic := '0';
    signal salida : std_logic_vector(7 downto 0) := (others => '0');
    signal valido : std_logic;
    signal empieza : std_logic := '0';
    
begin

    reset <= '0' after 15 ns;
    empieza <= '1' after 25 ns, '0' after 61 ns;
    entrada <= '1' after 80 ns, '0' after 100 ns, 
               '1' after 120 ns, '0' after 140 ns,
               '1' after 160 ns, '0' after 180 ns,
               '1' after 200 ns, '0' after 220 ns; 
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

end architecture bp_conversor;
