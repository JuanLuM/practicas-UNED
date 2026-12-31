library ieee;
use ieee.std_logic_1164.all;

-- conversor serie a paralelo
entity conversor is
    port(   DataOut: out std_logic_vector( 7 downto 0);
            Valid: out std_logic;
            Clk: in std_logic;
            Reset: in std_logic;
            Start: in std_logic;
            DataIn: in std_logic );
end entity conversor;

architecture convBehavioural of conversor is
    
    signal Content: std_logic_vector( 7 downto 0 ) := (others => '0');
    signal Flancos: natural range 0 to 7 := 0;
    signal ValidInternal: std_logic := '1';

begin

    -- Proceso que gestiona el circuito secuencial
    process(Clk)
    begin
        if rising_edge(Clk) then
            if Reset = '1' then
                Content <= (others => '0');
                Flancos <= 0;
                ValidInternal <= '1';
            elsif Start = '1' then 
                Content <= DataIn & Content(7 downto 1);
                Flancos <= 0;
                ValidInternal <= '0';
            elsif ValidInternal = '0' then
            -- ValidInternal = '0' significa que ya ha empezado a recibir
                Content <= DataIn & Content(7 downto 1);
                -- Flancos = 6, significa que este es el séptimo flanco
                if Flancos < 6 then
                    Flancos <= Flancos + 1;
                else
                    ValidInternal <= '1';
                end if;
            end if; 
        end if; -- rising_edge(Clk)
    end process;

    -- Proceso para gestionar la salida
    process (Content, ValidInternal)
    begin
        Valid <= ValidInternal;
        if(ValidInternal = '1') then
            DataOut <= Content;
        end if;
    end process;
    
end architecture convBehavioural;
