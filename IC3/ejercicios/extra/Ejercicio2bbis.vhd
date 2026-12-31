library ieee;
use ieee.std_logic_1164.all;

entity bp_conversor2 is
end bp_conversor2;

architecture bp_conversor of bp_conversor2 is

    -- Señales utilizadas para pasar valores a la entrada
    -- y comprobar la salida
    signal clk : std_logic := '0';
    signal reset : std_logic := '1';
    signal entrada : std_logic := '0';
    signal salida : std_logic_vector(7 downto 0) := (others => '0');
    signal valido : std_logic;
    signal empieza : std_logic := '0';
    
begin

    reset <= '0' after 15 ns, '1' after 580 ns, '0' after 600 ns;
    empieza <= '1' after 40 ns, '0' after 60 ns,
                '1' after 200 ns, '0' after 220 ns,
                '1' after 360 ns, '0' after 380 ns,
                '1' after 520 ns, '0' after 540 ns;
    entrada <= '1' after 80 ns, '0' after 100 ns, 
               '1' after 120 ns, '0' after 140 ns,
               '1' after 160 ns, '0' after 180 ns,
               '1' after 200 ns, '0' after 220 ns,
                '1' after 370 ns, '0' after 390 ns,
               '1' after 400 ns, '0' after 420 ns,
               '1' after 460 ns, '0' after 500 ns;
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
