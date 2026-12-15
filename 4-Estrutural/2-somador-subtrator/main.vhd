-- Utilizando os componentes somador_n e inversor_n escreva um Somador/Subtrator Combinacional de 8 bits (soma_sub_estrutural)
-- controlado por um único pino sub ('0' = soma A+BA+B; '1' = subtração A−B=A+B‾+1A−B=A+B+1). 
-- (Dica: ligue sub tanto no controle inv_en do inversor de B quanto no cin do somador!)

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity somador_subtrator is
    generic(N : integer := 7);
    port(
        enable: in std_logic; -- 0 = soma 1 = subtração
        in1, in2: in std_logic_vector(N downto 0);
        saida: out std_logic_vector(N downto 0)
    );
end somador_subtrator;

architecture estrutura of somador_subtrator is
    -- COMPONENTES
    component inversor is
        generic(N : integer := 7);
        port(
            enable: in std_logic;
            entrada: in std_logic_vector(N downto 0);
            saida: out std_logic_vector(N downto 0)
        );
    end component;

    component somador is
        generic(N: integer := 7);
        port(
            cin: in std_logic;
            in1, in2: in std_logic_vector(N downto 0);
            saida: out std_logic_vector(N downto 0)
        );
    end component;

    -- FIOS
    signal in2_tratado: std_logic_vector(N downto 0);

begin
    -- MAPEAMENTOS
    Inversor1: inversor
        generic map(N => N)
        port map (
            enable => enable,
            entrada => in2,
            saida => in2_tratado
        );

    Somador1: somador
        generic map(N => N)
        port map (
            cin => enable,
            in1 => in1,
            in2 => in2_tratado,
            saida => saida
        );
end estrutura;